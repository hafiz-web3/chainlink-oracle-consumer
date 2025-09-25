// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * Minimal Chainlink Price Feed consumer (ETH/USD example).
 * Works with Chainlink AggregatorV3Interface.
 */
interface AggregatorV3Interface {
  function latestRoundData() external view returns (
    uint80 roundId,
    int256 answer,
    uint256 startedAt,
    uint256 updatedAt,
    uint80 answeredInRound
  );
  function decimals() external view returns (uint8);
}

contract PriceFeedConsumer {
  AggregatorV3Interface public priceFeed;

  constructor(address _feed) {
    require(_feed != address(0), "feed required");
    priceFeed = AggregatorV3Interface(_feed);
  }

  /// @notice returns price with feed decimals (e.g., 8 for ETH/USD)
  function getPrice() external view returns (int256 price, uint8 decimals) {
    (, int256 answer, , ,) = priceFeed.latestRoundData();
    return (answer, priceFeed.decimals());
  }
}

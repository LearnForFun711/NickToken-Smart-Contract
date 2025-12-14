// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// 1. 引入庫 (Importing Library)
// 呢度可以直接用網址 import，Remix 會識得去 GitHub 抓
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

// 2. 定義合約 (Contract Definition)
// "is ERC20" 代表繼承 (Inheritance)，類似 C++ 既 class MyToken : public ERC20
contract MyFirstToken is ERC20 {
    
    // 3. 建構子 (Constructor)
    // 部署合約嗰一刻會執行一次，之後就唔會再行
    constructor() ERC20("Nic Nic", "Nic") {
        // 4. 鑄造代幣 (Minting)
        // 將 10,000 個幣發俾部署合約既人 (msg.sender)
        // 注意：區塊鏈無小數點，所以要乘 10^18
        _mint(msg.sender, 10000 * 10 ** decimals());
    }
}

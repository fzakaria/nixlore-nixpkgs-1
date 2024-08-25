From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE ISO Image Writer Unstable, is broken
Date: Sun, 25 Aug 2024 22:51:46 +0000
Message-ID: <337352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337352
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to write an ISO image to my USB stick with `kdePackages.isoimagewriter` and it keeps providing an error as seen in screenshot below. I then installed `popsicle` to write the same ISO to the same USB, and it worked with no issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `kdePackages.isoimagewriter` from Unstable channel
2. Write ISO to USB

### Expected behavior
ISO should write without error.

### Screenshots
![image](https://github.com/user-attachments/assets/517a8d89-d9c4-449d-8ce4-b064ede769e7)

### Additional context
NixOS and Nixpkg channels are both using unstable.

### Notify maintainers
@ilya-fedin 
@mjm 
@LunNova 
@NickCao 
@SuperSandro2000 
@thomas-huegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337352

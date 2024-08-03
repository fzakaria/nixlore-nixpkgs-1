From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Betterbird conflicts with Thunderbird when both running simultaneously
Date: Sat, 03 Aug 2024 04:09:06 +0000
Message-ID: <331914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331914
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Betterbird cannot run independently of Thunderbird when both are installed and running. Betterbird thinks it's Thunderbird and loads all of its data. Using profile manager to create a new profile and changing the profile directory does not solve the issue of running both applications at the same time independently of each other. This is not an issue on other distros such as Arch and Debian. Users like myself who use one for personal use and the other for work cannot do so because of this conflict.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Thunderbird and set it up.
2. Install Betterbird and launch it while Thunderbird is also running.
3. Use profile manger to change betterbird profile name and path and re-launch while thunderbird is still running.

### Expected behavior
I expected Betterbird to be able to run while Thunderbird is installed and running simultaneously without any conflict.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331914

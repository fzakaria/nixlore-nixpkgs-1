From: "sehe" <sehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] roon-server: 2.48.1517 -> 2.49.1525
Date: Wed, 16 Apr 2025 22:32:16 +0000
Message-ID: <399327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399327
X-GitHub-Login: sehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://community.roonlabs.com/t/roon-2-49-build-1525-and-arc-1-65-build-354-are-live/296975


## Things done

- Built on platform(s)
  - [ x] x86_64-linux
- [ x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ x] Tested basic functionality of all binary files (usually in `./result/bin/`)

Tested core functionality with clients on windows, android, iOS

Reviews requested from @lovesegfault @Ramblurr @SailorSnoW and perhaps @DirectXMan12

---
GitHub: https://github.com/NixOS/nixpkgs/pull/399327
base-commit: 8d280abb00a044d57bd29fb1a39b826a826f8109

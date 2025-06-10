From: "sehe" <sehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] roon-server: 2.51.1534 -> 2.52.1538
Date: Tue, 10 Jun 2025 16:00:52 +0000
Message-ID: <415616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415616
X-GitHub-Login: sehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://community.roonlabs.com/t/roon-2-52-build-1538-and-arc-1-67-build-360-are-live/300916

## Things done

- Built on platform(s)
  - [ x] x86_64-linux
- [ x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ x] Tested basic functionality of all binary files (usually in `./result/bin/`)

Tested core functionality with clients on windows, android, iOS

Reviews requested from @lovesegfault @Ramblurr @SailorSnoW and perhaps @DirectXMan12

---
GitHub: https://github.com/NixOS/nixpkgs/pull/415616
base-commit: 29d752f4199fb94a3003274165cb56e4f7a6747d

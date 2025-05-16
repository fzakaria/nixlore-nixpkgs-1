From: "sehe" <sehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Roon server 1534
Date: Fri, 16 May 2025 00:53:34 +0000
Message-ID: <407492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407492
X-GitHub-Login: sehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds on https://github.com/NixOS/nixpkgs/pull/402667 which was twice approved but not merged 

https://community.roonlabs.com/t/roon-2-51-and-arc-1-66-are-live/299274

## Things done

- Built on platform(s)
  - [ x] x86_64-linux
- [ x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ x] Tested basic functionality of all binary files (usually in `./result/bin/`)

Tested core functionality with clients on windows, android, iOS

Reviews requested from @lovesegfault @Ramblurr @SailorSnoW and perhaps @DirectXMan12

---
GitHub: https://github.com/NixOS/nixpkgs/pull/407492
base-commit: 7d78e04d4d13ce0b5a97ea52d4debf052756c30d

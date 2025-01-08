From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.41.1 -> 0.44.0, phoc: 0.41.0 -> 0.44.0, squeekboard: 1.41.0 -> 1.43.1
Date: Wed, 08 Jan 2025 02:56:32 +0000
Message-ID: <347307.c2576605872@nixpkgs.nixlore.dev>
In-Reply-To: <347307@nixpkgs.nixlore.dev>
References: <347307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347307#issuecomment-2576605872
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests now pass. `phosh-mobile-settings` can be updated later.

```rust
nixpkgs on phosh-0.42.0 [$] took 19s >>> git revert 9673dfc9770257cc8b48fed660fda689fd7c1bd2
Auto-merging pkgs/by-name/se/seatd/package.nix
[phosh-0.42.0 2526d27c25fa] Revert "seatd: 0.8.0 -> 0.9.1"
 1 file changed, 2 insertions(+), 2 deletions(-)
nixpkgs on phosh-0.42.0 [$?] took 5s >>> nix build .#nixosTests.phosh
nixpkgs on phosh-0.42.0 [$] took 3m29s >>> 
```

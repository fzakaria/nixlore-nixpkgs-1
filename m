From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.openai-triton: handle cache_key() generically
Date: Sat, 17 Feb 2024 13:02:47 +0000
Message-ID: <289530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289530
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In https://github.com/NixOS/nixpkgs/pull/286763 a conditionally applied patch was introduced to remove the dependency of ptxas when built with cuda support.

- [ ] Consider adjusting the patch so it can be applied unconditionally: https://github.com/NixOS/nixpkgs/pull/286763#discussion_r1486453413
- [ ] Consider upstreaming the patch.
- [ ] Consider replacing `cache_key()` with a constant function returning the nix hash of openai-triton



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289530

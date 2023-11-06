From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: nix_2_3 2.3.16 -> 2.3.17
Date: Mon, 06 Nov 2023 20:06:01 +0000
Message-ID: <265916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265916
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: nix_2_3
- Latest released version: 2.3.17 (see https://github.com/NixOS/nix/releases/tag/2.3.17)
- Current version on the unstable channel: 2.3.16
- Current version on the stable/release channel: 2.3.16
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@edolstra @lovesegfault @Artturin 

-----

Note for maintainers: Please tag this issue in your PR.

See https://github.com/NixOS/nix/issues/9244#issuecomment-1795041731 for context.

The release script apparently doesn't upload source tarballs anymore, so 2.3.17 sources look more like the other ones.

There's a bunch of `atLeast24` expressions in `pkgs/tools/package-management/nix/common.nix` that might need to be revisited.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265916

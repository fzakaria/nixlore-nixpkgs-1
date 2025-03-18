From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] closureInfo: write a doc comment
Date: Tue, 18 Mar 2025 20:59:30 +0000
Message-ID: <391079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391079
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To see it, run `:doc (closureInfo.__functor closureInfo)` in `nix repl -f.` on Nix before 2.256 and `:doc closureInfo` on Nix 2.26+.

~This is how I discovered that `:doc` doesn't work on build helpers that are brought into the top level with `callPackage`.~

This is also how I discovered that Nix 2.26 does the right thing and sees through that!

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391079
base-commit: 62ee197f6a32a49ce75c691d2f570147904657bc

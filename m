From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go-mockery is not overridable because of rec attrset
Date: Fri, 20 Oct 2023 08:53:48 +0000
Message-ID: <262237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262237
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
See https://vid.bina.me/tools/nix/nix-set-laziness/ for context on rec attrset laziness.

I propose moving version argument up to the top-level arguments of `go-mockery/default.nix`, which then will be easily overridable by using `go-mockery.override { version = "vN.N.N"; }`. I'm not aware of other ways to fix this.

### Steps to reproduce
Try to override version of the package, which produces binary with incorrect version.

## Technical details

## Package maintainer
@cideM

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262237

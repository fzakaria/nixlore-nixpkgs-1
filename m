From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using a custom libc derivation
Date: Mon, 29 Apr 2024 01:34:33 +0000
Message-ID: <307600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307600
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have asked in several places but for some reason no one seems to have a  proper solution to my problem. I want to use a custom libc with nixpkgs (for example, LLVM Libc, bionic or apple's libc built from upstream sources instead of prebuilt nixpkgs packages) and I cannot seem to find a way to override the libc easily by providing a derivation. All I could find is how to override it via a string such as `libc = "musl"` which doesn't help me here.

If this is not supported already, adding support for this could also make #296577 easier. Additionally, this could make porting libc++ or even nix to a new OS simpler. 

If this is already supported I'd at least like for this be documented somewhere.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307600

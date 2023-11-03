From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Guile JIT no longer needs to be disabled on Aarch64 Mac OS
Date: Fri, 03 Nov 2023 19:24:51 +0000
Message-ID: <265300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265300
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/176015fc743583e30581c23bfda2bf848dd4d67d/pkgs/development/interpreters/guile/3.0.nix#L109

The upstream bug was fixed in Guile 3.0.8 or 3.0.9. This line can be removed.

@civodul @lovek323 @vrthra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265300

From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: noto-fonts (swap out unhinted for hinted version)
Date: Wed, 31 Jan 2024 14:47:38 +0000
Message-ID: <285289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285289
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noto Fonts hinted

**Metadata**

* homepage URL: https://github.com/notofonts/noto-fonts/blob/main/FAQ.md
* source URL: https://github.com/notofonts/notofonts.github.io
* license: ofl
* platforms: all

---
As mentioned in  https://github.com/NixOS/nixpkgs/issues/247018, currently the unhinted Noto fonts are packaged.
Google themselves recommend hinted fonts for Windows/Linux and unhinted on Android.
The overwhelming majority of Nix(OS) users seems to be on Linux.
Packaging the hinted fonts as noto-fonts/cjk, and repackaging the old unhinted fonts as noto-fonts-unhinted and noto-cjk-unhinted seems like it might be beneficial to most Nix(OS) users.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285289

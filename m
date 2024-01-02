From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Potential utility to install package icons
Date: Tue, 02 Jan 2024 11:16:04 +0000
Message-ID: <278256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278256
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having recently learnt about [`installShellFiles` hook](https://github.com/NixOS/nixpkgs/blob/f459921fa4f1990d81b7e5fa768b08b66bde3c9f/doc/hooks/installShellFiles.section.md), I think there should be one for installing icons as well.

Since a lot of derivations install `*.desktop` files (using the convenient `copyDesktopItems` and `makeDesktopItem` combo), they also need to install the corresponding icons; and this is done currently with either `cp` or `install` into `$out/share/icons/hicolor/*/apps`.

I think this can be simplified by making available an `installIcon` command, much like `installManPage`. Just wanted to get comments on this; if it gets somewhere, I could PR the concluded changes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278256

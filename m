From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a way to add/modify devices in libratbag
Date: Mon, 06 May 2024 04:01:58 +0000
Message-ID: <309453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309453
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently libratbag hasn't made a new release in a while and I have a Logitech mouse that is supported but isn't in the list (libratbag/libratbag#1389) so it would be nice to have a way to add devices manually

I guess the diy alternative would be to `overrideAttrs` of the package and make a new one and manually add it to systemd as the `service.ratbagd` doesn't add a way to modify the package used and just lets you enable it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309453

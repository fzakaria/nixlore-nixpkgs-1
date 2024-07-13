From: "lalishansh" <lalishansh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package name gnome keyring service in Greetd.nix.
Date: Sat, 13 Jul 2024 20:19:43 +0000
Message-ID: <326899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326899
X-GitHub-Login: lalishansh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
https://github.com/NixOS/nixpkgs/blob/a02e85f85ffcd4d7e8c93f78b3bedbd0d8ead942/nixos/modules/services/display-managers/greetd.nix#L68
From what I know gnome.gnome-keyring is renamed to gnome-keyring.
Noticed since my gnome-keyring service is not starting 

### Steps To Reproduce
Build nixos config with greetd and gnome-keyring

### Expected behavior
Gnome-keyring auto starts

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326899

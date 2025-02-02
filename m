From: "cfouche3005" <cfouche3005@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incus Module: remove spice-gtk
Date: Sun, 02 Feb 2025 13:10:50 +0000
Message-ID: <378812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378812
X-GitHub-Login: cfouche3005
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using incus module, it automatically install spice-gtk (which come with a bunch of graphical dependencies) even on full headless install of Nixos. The installation of spice-gtk and it dependencies take a lot of disk space and it's not used in headless installation.
Can we remove it from the module ? Or at least add an option to remove it (like `graphicalSupport = false;` )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378812

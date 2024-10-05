From: "useEffects" <useEffects@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Installer broken on nvidia multimonitor setup
Date: Sat, 05 Oct 2024 07:19:23 +0000
Message-ID: <346621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346621
X-GitHub-Login: useEffects
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce the behavior:
1. Try to install latest nixos using the iso in nvidia multi monitor setup

Can see display manager service getting started at the boot, immediately goes to a crashed out screen. I was able to install nixos by unplugging monitors connected to my GPU, but then after installing I was able to use only one of the two monitors connected to the GPU at the same time and not both. Monitor connected to cpu worked fine.

I was using gnome on xorg only

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346621

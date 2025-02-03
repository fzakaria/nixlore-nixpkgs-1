From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Mon, 03 Feb 2025 21:09:55 +0000
Message-ID: <376800.r2588686111@nixpkgs.nixlore.dev>
In-Reply-To: <376800@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#pullrequestreview-2588686111
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are still a lot of broken patches. I didn't de-dupe this list, but all of these failed to build.

```
dropbox-cli
budgie-control-center
cbmc
gdm
gnome-control-center
gnome-initial-setup
gnome-session
gnome-settings-daemon
gnome-shell
gnome-software
gvfs
minigalaxy
muffin
nautilus-python
onboard
pretix
speechd
sway-unwrapped
swayfx-unwrapped
dotnetCorePackages
luajit
gssdp-tools
libpeas2
libvirt
wayqt
webkitgtk_4_0
webkitgtk_4_1
webkitgtk_6_0
clasp-common-lisp
luaPackages.nfd
python3Packages.django_2
python3Packages.django_3
python3Packages.django_4
python3Packages.django_5
python3Packages.glymur
python3Packages.netmap
python3Packages.wandb
python3Packages.wxpython_4_2
kinfocenter
plasma-workspace
udisks
udisks2
home-assistant
networkmanager
```

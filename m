From: "trzpiot" <trzpiot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gnomeExtension.switcher_=E2=86=92_42?=
Date: Wed, 09 Oct 2024 20:27:57 +0000
Message-ID: <327157.c2403370071@nixpkgs.nixlore.dev>
In-Reply-To: <327157@nixpkgs.nixlore.dev>
References: <327157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327157#issuecomment-2403370071
X-GitHub-Login: trzpiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most GNOME extensions are updated via a [Python script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/update-extensions.py) (switcher included). However, the script must be executed, reviewed and merged manually. Unfortunately, this takes time.

There is a PR open (https://github.com/NixOS/nixpkgs/pull/335820) that updates the extensions. So lets wait and see. :)

edit: After the issue was created, the GNOME extensions were updated. In EGO the latest version is 41 ([Link](https://extensions.gnome.org/extension/973/switcher/)), so the same as in Nixpkgs ([Link](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=gnomeExtensions.switcher)). So the issue can be closed?

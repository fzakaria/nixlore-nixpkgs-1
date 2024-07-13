From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
Date: Sat, 13 Jul 2024 10:05:45 +0000
Message-ID: <326675.c2226844111@nixpkgs.nixlore.dev>
In-Reply-To: <326675@nixpkgs.nixlore.dev>
References: <326675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326675#issuecomment-2226844111
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just don't know why it creates `$out/share/icons/hicolor` folder symlink...

That is created by hicolorIconThemeHook: https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh

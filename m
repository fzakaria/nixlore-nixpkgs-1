From: "1emank" <1emank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libadwaita-without-adwaita
Date: Mon, 29 Dec 2025 21:44:52 +0000
Message-ID: <270458.c3697606252@nixpkgs.nixlore.dev>
In-Reply-To: <270458@nixpkgs.nixlore.dev>
References: <270458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270458#issuecomment-3697606252
X-GitHub-Login: 1emank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I'd say it's something in the general interest of anyone who doesn't use Gnome but may use some libadwaita apps, like gnome-boxes or flatseal (to the point it should be a default).

If it's against some crucial philosophy of nixpkgs, maybe instead of a package it could be a configuration option. Maybe something under `programs.libadwaita`? It could be this, or [libadapta](https://github.com/xapp-project/libadapta), which from what I understand (although I'm not an expert), it's less of a hack and more like a proper library to substitute libadwaita.

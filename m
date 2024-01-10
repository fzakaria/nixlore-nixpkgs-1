From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.arcmenu: custom menu categories not working
Date: Wed, 10 Jan 2024 10:04:19 +0000
Message-ID: <279230.c1884540691@nixpkgs.nixlore.dev>
In-Reply-To: <279230@nixpkgs.nixlore.dev>
References: <279230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279230#issuecomment-1884540691
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended my deep analysis. NixOS is affected by the issue because of its nature to use symlinks pointing Nix store, but it is not the cause, it is just a consequence. The detailed tests can be found here:
* https://gitlab.com/arcmenu/ArcMenu/-/issues/355
* https://gitlab.gnome.org/GNOME/gnome-menus/-/issues/20

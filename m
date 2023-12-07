From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Thu, 07 Dec 2023 18:15:23 +0000
Message-ID: <272092.rc1419426616@nixpkgs.nixlore.dev>
In-Reply-To: <272092.rc1418023744@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.rc1418023744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1419426616
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtkclipblock/default.nix b/pkgs/tools/misc/gtkclipblock/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "gtkclipblock";
> +  version = "0.2.2";
> +
> +  src = source;
> +
> +  nativeBuildInputs = [ meson cmake ninja pkg-config ];
> +
> +  buildInputs = [ gtk2 gtk3 gtk4 ];

Lemme see if I understood.

The options below are mutually exclusive? Only one can be checked at a time?

- [ ] gtk2
- [ ] gtk3
- [ ] gtk4
- [ ] gtk2 and gtk3 and gtk4

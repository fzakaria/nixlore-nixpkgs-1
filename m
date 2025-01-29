From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chirpstack: init at 4.10.2
Date: Wed, 29 Jan 2025 22:54:56 +0000
Message-ID: <358582.rc1934766035@nixpkgs.nixlore.dev>
In-Reply-To: <358582.patch.c2203f555eff@nixpkgs.nixlore.dev>
References: <358582@nixpkgs.nixlore.dev> <358582.patch.c2203f555eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358582#discussion_r1934766035
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,6 +356,7 @@ in
>        localtimed = 325;
>        automatic-timezoned = 326;
>        whisparr = 328;
> +      chirpstack = 329;

Can this not run with DynamicUser? We try to avoid allocating any new static ids, as explained in the comment at the top of this file.

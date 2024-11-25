From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpipe: 12.0 -> 13.2
Date: Mon, 25 Nov 2024 04:58:32 +0000
Message-ID: <358493.rc1855802571@nixpkgs.nixlore.dev>
In-Reply-To: <358493.patch.14ce5a5a3d7f@nixpkgs.nixlore.dev>
References: <358493@nixpkgs.nixlore.dev> <358493.patch.14ce5a5a3d7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358493#discussion_r1855802571
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
> @@ -21,6 +21,9 @@
>  , libXrender
>  , libXtst
>  , libXxf86vm
> +, util-linux
> +, socat
> +, hicolor-icon-theme

please remove

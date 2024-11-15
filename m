From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chirpstack-concentratord: init at 4.4.2
Date: Fri, 15 Nov 2024 15:48:54 +0000
Message-ID: <353921.rc1844086931@nixpkgs.nixlore.dev>
In-Reply-To: <353921.rc1841491536@nixpkgs.nixlore.dev>
References: <353921@nixpkgs.nixlore.dev> <353921.rc1841491536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353921#discussion_r1844086931
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libloragw-sx1301/package.nix b/pkgs/by-name/li/libloragw-sx1301/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  makeFlags = [
> +    "-e"
> +    "-C"
> +    "libloragw"
> +  ];
> +
> +  installPhase = ''

Fixed in 1ec52f0b996b

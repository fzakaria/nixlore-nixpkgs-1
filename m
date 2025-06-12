From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmodstudio: init at 2.03.07
Date: Thu, 12 Jun 2025 09:14:00 +0000
Message-ID: <413330.rc2142138176@nixpkgs.nixlore.dev>
In-Reply-To: <413330.rc2142078567@nixpkgs.nixlore.dev>
References: <413330@nixpkgs.nixlore.dev> <413330.rc2142078567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413330#discussion_r2142138176
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmodstudio/package.nix b/pkgs/by-name/fm/fmodstudio/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +    dbus
> +    krb5
> +    xcbutilcursor
> +    xcbutilkeysyms
> +    xcbutilwm
> +  ];
> +
> +  unpackPhase = ''

you can use unpackCmd instead of setting unpackPhase

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mediasynclite: init at 0.4.2
Date: Thu, 23 May 2024 10:56:41 +0000
Message-ID: <294716.rc1611467460@nixpkgs.nixlore.dev>
In-Reply-To: <294716.rc1606061327@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev> <294716.rc1606061327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716#discussion_r1611467460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +   curl
> +   openssl.dev
> +   jansson
> +  ];
> +
> +  nativeBuildInputs = [
> +   gtk3
> +   glib

That comment was only about line 28, gsettings-desktop-schemas, not the entire list.

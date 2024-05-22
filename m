From: "tobz619" <tobz619@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mediasynclite: init at 0.4.2
Date: Wed, 22 May 2024 19:57:37 +0000
Message-ID: <294716.rc1610571448@nixpkgs.nixlore.dev>
In-Reply-To: <294716.rc1606061327@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev> <294716.rc1606061327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716#discussion_r1610571448
X-GitHub-Login: tobz619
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

I've added strictDeps: [earlier](https://github.com/NixOS/nixpkgs/pull/294716#discussion_r1554569226) you asked me to move them to `nativeBuildInputs`

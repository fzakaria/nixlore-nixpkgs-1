From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.2.4 -> 9.0.0
Date: Wed, 24 Apr 2024 18:53:12 +0000
Message-ID: <298097.rc1578367140@nixpkgs.nixlore.dev>
In-Reply-To: <298097.rc1578256050@nixpkgs.nixlore.dev>
References: <298097@nixpkgs.nixlore.dev> <298097.rc1578256050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298097#discussion_r1578367140
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -274,6 +265,7 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ eelco qyliss ];
>      platforms = platforms.unix;
> +    broken = stdenv.hostPlatform.system == "x86_64-darwin";

It's not marked broken "out of caution", it's marked broken because it doesn't build.

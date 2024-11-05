From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Tue, 05 Nov 2024 12:37:19 +0000
Message-ID: <351933.rc1829280842@nixpkgs.nixlore.dev>
In-Reply-To: <351933.rc1829268914@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.rc1829268914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1829280842
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marytts/package.nix b/pkgs/by-name/ma/marytts/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Open-source, multilingual text-to-speech synthesis system written in pure Java";
> +    homepage = "https://marytts.github.io/";
> +    license = lib.licenses.lgpl3Only;
> +    platforms = lib.platforms.all;

I think that is more correct actually

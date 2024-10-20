From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Sun, 20 Oct 2024 15:44:22 +0000
Message-ID: <342365.rc1807875595@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1807766273@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1807766273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1807875595
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,267 @@
> [...]
> +    enableParallelBuilding = true;
> +    buildFlags = "verbose=true config=release ocgcore";
> +    makeFlags = "-C build";
> +
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      cp bin/release/libocgcore.a $out/bin
> +    '';

Same question above

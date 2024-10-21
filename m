From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Mon, 21 Oct 2024 23:59:52 +0000
Message-ID: <342365.rc1809673256@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1809647052@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1809647052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1809673256
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,320 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +  };
> +
> +  ocgcore = stdenv.mkDerivation rec {
> +    pname = "ygopro-core";
> +    version = deps.ocgcore-rev;

I pinged him anyways

From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrtool: init at 0.8.4
Date: Wed, 08 Nov 2023 17:06:40 +0000
Message-ID: <266163.rc1386948602@nixpkgs.nixlore.dev>
In-Reply-To: <266163.rc1386489723@nixpkgs.nixlore.dev>
References: <266163@nixpkgs.nixlore.dev> <266163.rc1386489723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266163#discussion_r1386948602
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-FoWUGhNfVILpYxmsnSzRIM1+R9/xFxCF7W1sdiHaAiA=";
> +  };
> +
> +  cargoSha256 = "sha256-mtejnHCkN2krgFAneyyBpvbv5PZO3GigM2DJqrbHim4=";
> +
> +  meta = with lib; {
> +    platforms = platforms.unix;

Done, thanks!

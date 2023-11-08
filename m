From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrtool: init at 0.8.4
Date: Wed, 08 Nov 2023 00:32:38 +0000
Message-ID: <266163.rc1385796136@nixpkgs.nixlore.dev>
In-Reply-To: <266163.patch.9a863b804489@nixpkgs.nixlore.dev>
References: <266163@nixpkgs.nixlore.dev> <266163.patch.9a863b804489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266163#discussion_r1385796136
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "qrtool";
> +    rev = "v${version}";
> +    sha256 = "sha256-FoWUGhNfVILpYxmsnSzRIM1+R9/xFxCF7W1sdiHaAiA=";
> +  };
> +
> +  cargoSha256 = "sha256-mtejnHCkN2krgFAneyyBpvbv5PZO3GigM2DJqrbHim4=";
> +
> +  meta = with lib; {

Could you add the changelog here? It looks like it's at `changelog = "https://github.com/sorairolake/qrtool/blob/v{version}/CHANGELOG.adoc";` but do double-check that. thanks!

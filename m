From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hieroglyphic: 1.1.0 -> 2.1.0
Date: Thu, 21 Nov 2024 18:39:40 +0000
Message-ID: <357401.rc1852670357@nixpkgs.nixlore.dev>
In-Reply-To: <357401.rc1852116097@nixpkgs.nixlore.dev>
References: <357401@nixpkgs.nixlore.dev> <357401.rc1852116097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357401#discussion_r1852670357
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hieroglyphic/package.nix b/pkgs/by-name/hi/hieroglyphic/package.nix
> @@ -19,18 +19,18 @@
> [...]
> +  version = "2.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "FineFindus";
>      repo = "Hieroglyphic";
>      rev = "refs/tags/v${finalAttrs.version}";
> -    hash = "sha256-8UUFatJwtxqumhHd0aiPk6nKsaaF/jIIqMFxXye0X8U=";
> +    hash = "sha256-bRxG+NHwHPJ2J/zTFks6M/Uy7XQ0cm8FBzlBC4yORm4=";

Very weird that darwin gets a different hash. Will try to compare the directories.

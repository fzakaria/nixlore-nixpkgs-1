From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfreeze: 0-unstable-2024-05-23 -> 0-unstable-2024-09-20
Date: Mon, 21 Oct 2024 20:22:05 +0000
Message-ID: <343515.rc1809473351@nixpkgs.nixlore.dev>
In-Reply-To: <343515.rc1808362283@nixpkgs.nixlore.dev>
References: <343515@nixpkgs.nixlore.dev> <343515.rc1808362283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343515#discussion_r1809473351
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayfreeze/package.nix b/pkgs/by-name/wa/wayfreeze/package.nix
> @@ -2,20 +2,23 @@
> [...]
>      repo = "wayfreeze";
> -    rev = "069dea0b832bd5b7a7872a57bd53f51cd377f206";
> -    hash = "sha256-3btFzZbkHT6kBBA3M7OwFsD710VpMiHSXIpHmvCD/es=";
> +    rev = "dcbe2690ce41a286ef1eed54747bac47cee6dc2c";
> +    hash = "sha256-XlZSVN/kTSA5X/kTpD/Hr5YBXdfh8gJPq5Da4tL0Gpk=";
>    };
>  
> +  passthru.updateScript = unstableGitUpdater { };

If you don't define a branch, `nix-update` will default to `HEAD`. This basically forces nix-update to do unstable updates.

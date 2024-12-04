From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanidm: add support for multiple versions
Date: Wed, 04 Dec 2024 13:36:41 +0000
Message-ID: <357734.rc1869512409@nixpkgs.nixlore.dev>
In-Reply-To: <357734.rc1869334420@nixpkgs.nixlore.dev>
References: <357734@nixpkgs.nixlore.dev> <357734.rc1869334420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357734#discussion_r1869512409
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1913,6 +1913,9 @@ with pkgs;
>  
>    gopass-summon-provider = callPackage ../tools/security/gopass/summon.nix { };
>  
> +  kanidm_1_3 = callPackage ../by-name/ka/kanidm/1_3.nix { };
> +  kanidm_1_4 = callPackage ../by-name/ka/kanidm/1_4.nix { };
> +

Done, I also added provisioning packages for the new versioning.

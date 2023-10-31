From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Tue, 31 Oct 2023 21:05:22 +0000
Message-ID: <264454.rc1378165291@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#discussion_r1378165291
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32571,6 +32571,8 @@ with pkgs;
>  
>    popura = callPackage ../tools/networking/popura { };
>  
> +  portmaster = callPackage ../by-name/po/portmaster {};
> +

This is no longer necessary with the `by-name` structure, so should be removed.

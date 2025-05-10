From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-relay-typefaces: init at 2025-03-20, subsumes kreative-square-fonts
Date: Sat, 10 May 2025 05:11:29 +0000
Message-ID: <399148.rc2082842259@nixpkgs.nixlore.dev>
In-Reply-To: <399148.rc2072563539@nixpkgs.nixlore.dev>
References: <399148@nixpkgs.nixlore.dev> <399148.rc2072563539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399148#discussion_r2082842259
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15645,6 +15645,13 @@ with pkgs;
>      vm = callPackage ../applications/audio/open-music-kontrollers/vm.nix { };
>    };
>  
> +  inherit (callPackages ../data/fonts/open-relay { })
> +    constructium
> +    fairfax
> +    fairfax-hd
> +    kreative-square

Tough call since I don’t see it as much with everything trying to flatten (tho I prefer nesting myself).

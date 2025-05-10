From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-relay-typefaces: init at 2025-03-20, subsumes kreative-square-fonts
Date: Sat, 10 May 2025 16:08:40 +0000
Message-ID: <399148.rc2083228778@nixpkgs.nixlore.dev>
In-Reply-To: <399148.rc2072563539@nixpkgs.nixlore.dev>
References: <399148@nixpkgs.nixlore.dev> <399148.rc2072563539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399148#discussion_r2083228778
X-GitHub-Login: flokli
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

> If I were a Nixpkgs maintainer, I would personally like to see fonts in its own attrset like [...]

You /are/ a nixpkgs maintainer. You might not have the commit bit yet, but that's not a requirement to propose refactors in nixpkgs. It's more of a Do-ocracy, there's not a font institution inside the community responsible for a fonts attribute :laughing: 

If you're serious about this, open an issue, highlighting people previously involved. Maybe prototype on the "how" somewhere local before, and open a draft PR once it cooked a bit more. This shouldn't be self-merged anyways, but needs to be reviewed by people frequently interacting with the font system, so commit bits are orthogonal.

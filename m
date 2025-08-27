From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Wed, 27 Aug 2025 03:16:53 +0000
Message-ID: <306767.rc2302735107@nixpkgs.nixlore.dev>
In-Reply-To: <306767.rc2302728040@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.rc2302728040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r2302735107
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    maintainers = with lib.maintainers; [
> +      PaulGrandperrin
> +      normalcea
> +      sigmasquadron
> +    ];
> +    mainProgram = "io.github.fgsfdsfgs.perfect_dark";
> +    platforms = lib.platforms.linux;
> +    hydraPlatforms = [ ];

Well, it doesn't hurt, and would still prevent this from being built if [RFC #185](https://www.github.com/NixOS/rfcs/pull/185) or something like it begins building `unfree` software.

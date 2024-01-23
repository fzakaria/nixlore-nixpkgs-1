From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixfmt-rfc-style: init at unstable-2024-01-15
Date: Tue, 23 Jan 2024 17:38:02 +0000
Message-ID: <276503.rc1463700438@nixpkgs.nixlore.dev>
In-Reply-To: <276503.rc1454031555@nixpkgs.nixlore.dev>
References: <276503@nixpkgs.nixlore.dev> <276503.rc1454031555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276503#discussion_r1463700438
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix b/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +  jailbreak = true;
> +  homepage = "https://github.com/serokell/nixfmt";
> +  description = "An opinionated formatter for Nix";
> +  license = lib.licenses.mpl20;
> +  mainProgram = "nixfmt";
> +  maintainers = [
> +    lib.maintainers._0x4A6F lib.maintainers.infinisil

Done, created the tentative `lib.teams.formatter` with all the members from the current RFC draft (though I can't add @Sereja313 since they're not a Nixpkgs maintainer), and assigned it as a maintainer of this package.

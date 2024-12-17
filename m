From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-vm-tools: add missing license and cleanup
Date: Tue, 17 Dec 2024 16:43:17 +0000
Message-ID: <365675.rc1888863200@nixpkgs.nixlore.dev>
In-Reply-To: <365675.patch.fa24aa68b98c@nixpkgs.nixlore.dev>
References: <365675@nixpkgs.nixlore.dev> <365675.patch.fa24aa68b98c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365675#discussion_r1888863200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
> @@ -39,6 +39,15 @@
> [...]
> +  inherit (lib)
> +    licenses
> +    maintainers
> +    makeBinPath
> +    optional
> +    optionals
> +    ;
> +in

IMO we don't want to maintain such lists. Prefixing the functions with lib. is easier especially when rebasing patches.

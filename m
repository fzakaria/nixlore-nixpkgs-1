From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lixPackageSets.stable.nix-fast-build: init
Date: Tue, 22 Apr 2025 18:31:16 +0000
Message-ID: <396601.rc2054655843@nixpkgs.nixlore.dev>
In-Reply-To: <396601.rc2051592913@nixpkgs.nixlore.dev>
References: <396601@nixpkgs.nixlore.dev> <396601.rc2051592913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396601#discussion_r2054655843
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -85,6 +85,8 @@ let
>          nix-eval-jobs = self.callPackage (callPackage ./common-nix-eval-jobs.nix nix-eval-jobs-args) {
>            stdenv = lixStdenv;
>          };
> +
> +        nix-fast-build = self.callPackage ../../../../pkgs/by-name/ni/nix-fast-build/package.nix { };

@pbsds Yes, that's what the Lix NixOS module does, we want to get it upstreamed (and adding `lixPackageSets` has been in service of that goal) but it hasn't happened yet

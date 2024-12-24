From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-calculator: init at 0-unstable-2024-09-07
Date: Tue, 24 Dec 2024 05:30:42 +0000
Message-ID: <340725.rc1896409127@nixpkgs.nixlore.dev>
In-Reply-To: <340725.patch.2418d72c8a7c@nixpkgs.nixlore.dev>
References: <340725@nixpkgs.nixlore.dev> <340725.patch.2418d72c8a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340725#discussion_r1896409127
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-calculator/package.nix b/pkgs/by-name/co/cosmic-calculator/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  just,
> +  cosmic-icons,
> +}:
> +let
> +  commitDate = "2024-09-07";
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "cosmic-calculator";

The package name is `cosmic-ext-calculator` in upstream, so I think this should be renamed to it

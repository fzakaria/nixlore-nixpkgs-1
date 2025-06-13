From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgdataopt: init at 2023-04-18
Date: Fri, 13 Jun 2025 21:21:46 +0000
Message-ID: <411804.rc2146109250@nixpkgs.nixlore.dev>
In-Reply-To: <411804.patch.336fdf317839@nixpkgs.nixlore.dev>
References: <411804@nixpkgs.nixlore.dev> <411804.patch.336fdf317839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411804#discussion_r2146109250
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgdataopt/package.nix b/pkgs/by-name/im/imgdataopt/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    updateScript = unstableGitUpdater { };
> +  };
> +
> +  meta = {
> +    description = "A command-line tool that converts PNG and PNM raster (bitmap) image formats to each other, doing some lossless size optimizations";

Fixed

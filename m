From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: 7.6.0 -> 7.7.0
Date: Sun, 17 Dec 2023 02:45:17 +0000
Message-ID: <272697.rc1428994056@nixpkgs.nixlore.dev>
In-Reply-To: <272697.patch.344d4e77da0a@nixpkgs.nixlore.dev>
References: <272697@nixpkgs.nixlore.dev> <272697.patch.344d4e77da0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272697#discussion_r1428994056
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -32,21 +32,21 @@
> [...]
>    };
>  
>    regression_src = fetchFromGitHub {
>      owner = "Xyce";
>      repo = "Xyce_Regression";
>      rev = "Release-${version}";
> -    sha256 = "sha256-uEoiKpYyHmdK7LZ1UNm2d3Jk8+sCwBwB0TCoHilIh74=";
> +    sha256 = "192v4qfhph9za047m1869zhbvfkgzzfhl8j78jp9pp17az8ncg48";

here too

From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hellmaker: init 0-unstable-2023-03-18
Date: Sat, 25 May 2024 14:11:58 +0000
Message-ID: <314583.rc1614694041@nixpkgs.nixlore.dev>
In-Reply-To: <314583.patch.c5916c86e95a@nixpkgs.nixlore.dev>
References: <314583@nixpkgs.nixlore.dev> <314583.patch.c5916c86e95a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314583#discussion_r1614694041
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hellmaker/package.nix b/pkgs/by-name/he/hellmaker/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "hellMaker";
> +    rev = "2e9efe2aed9412f67a8606544392a2df10d3a2d0";
> +    hash = "sha256-zbtzlYGCLW/lt7GJvMHao/MZhdghNBQCQsjUImL1RC4=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''

Install hooks are missing.

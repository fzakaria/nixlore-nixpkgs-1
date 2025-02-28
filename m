From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] r8125: 9.014.01 -> 9.015.00
Date: Fri, 28 Feb 2025 02:00:21 +0000
Message-ID: <385583.rc1974622637@nixpkgs.nixlore.dev>
In-Reply-To: <385583.patch.72fced4470a4@nixpkgs.nixlore.dev>
References: <385583@nixpkgs.nixlore.dev> <385583.patch.72fced4470a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385583#discussion_r1974622637
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -9,20 +9,19 @@ stdenv.mkDerivation rec {
> [...]
>      repo = "r8125";
>      rev = version;
> -    sha256 = "sha256-vYgAOmKFQZDKrZsS3ynXB0DrT3wU0JWzNTYO6FyMG9M=";
> +    sha256 = "sha256-ceJXSOyAFis2RVhjVhtoGai4/22Si4j1OG083A2jlt0=";
>    };
>  
>    hardeningDisable = [ "pic" ];
> -

Keep the empty line I guess?

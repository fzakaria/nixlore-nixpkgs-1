From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kstars: 3.6.7 -> 3.6.9
Date: Mon, 12 Feb 2024 10:53:16 +0000
Message-ID: <281099.rc1486017478@nixpkgs.nixlore.dev>
In-Reply-To: <281099.rc1485200884@nixpkgs.nixlore.dev>
References: <281099@nixpkgs.nixlore.dev> <281099.rc1485200884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281099#discussion_r1486017478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
> @@ -1,36 +1,86 @@
> [...]
>    pname = "kstars";
> -  version = "3.6.7";
> +  version = "3.6.8";
>  
> -  src = fetchurl {
> -    url = "mirror://kde/stable/kstars/kstars-${version}.tar.xz";
> -    sha256 = "sha256-uEgzvhlHHpXyvi3Djfwg3GmYeZq+r48m7OJFIDARpe4=";
> +  src = fetchFromGitHub {

Then we should at least use the upstream repo, not the mirror to GitHub

https://invent.kde.org/education/kstars/-/branches

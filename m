From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio: 4.4.165 -> 4.4.168
Date: Sat, 14 Sep 2024 09:26:10 +0000
Message-ID: <326389.rc1759704020@nixpkgs.nixlore.dev>
In-Reply-To: <326389.rc1759649540@nixpkgs.nixlore.dev>
References: <326389@nixpkgs.nixlore.dev> <326389.rc1759649540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326389#discussion_r1759704020
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/stremio/default.nix b/pkgs/applications/video/stremio/default.nix
> @@ -13,19 +13,19 @@
> [...]
> -  version = "4.4.165";
> +  version = "4.4.168";
>  
>    src = fetchFromGitHub {
>      owner = "Stremio";
>      repo = pname;
> -    rev = "v${version}";
> +    rev = "v${version}-qt6";

Good catch! For now I've converted the PR to update to the latest qt5 release.
The qt6 will need more significant modifications, so it might be a good idea to track that in a separate commit.

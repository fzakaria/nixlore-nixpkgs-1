From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] gitea: 1.20.5 -> 1.20.6
Date: Fri, 01 Dec 2023 23:37:18 +0000
Message-ID: <271552.rc1412664389@nixpkgs.nixlore.dev>
In-Reply-To: <271552.patch.2a79cbdc4cd2@nixpkgs.nixlore.dev>
References: <271552@nixpkgs.nixlore.dev> <271552.patch.2a79cbdc4cd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271552#discussion_r1412664389
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
> @@ -20,12 +20,12 @@
> [...]
> -  version = "1.20.5";
> +  version = "1.20.6";
>  
>    # not fetching directly from the git repo, because that lacks several vendor files for the web UI
>    src = fetchurl {
> -    url = "https://dl.gitea.com/gitea/${version}/gitea-src-${version}.tar.gz";
> -    hash = "sha256-cH/AHsFXOdvfSfj9AZUd3l/RlYE06o1ByZu0vvGQuXw=";
> +    url = "https://dl.gitea.com/gitea/${version}/v${version}/gitea-src-${version}.tar.gz";

ack. sorry for this review. The release action had some outdated logic which pushed the path to an incorrect place. I've moved the files to the appropriate place.

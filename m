From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.controller-topology-project: 1.0.1 -> 1.0.2
Date: Wed, 05 Feb 2025 02:42:02 +0000
Message-ID: <379463.rc1942170868@nixpkgs.nixlore.dev>
In-Reply-To: <379463.patch.5510933fac28@nixpkgs.nixlore.dev>
References: <379463@nixpkgs.nixlore.dev> <379463.patch.5510933fac28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379463#discussion_r1942170868
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/controller-topology-project/default.nix b/pkgs/applications/video/kodi/addons/controller-topology-project/default.nix
> @@ -8,13 +8,13 @@
> [...]
>      pname = "controller-topology-project";
> -    version = "1.0.1";
> +    version = "1.0.2";
>  
>      src = fetchFromGitHub {
>        owner = "kodi-game";
>        repo = "controller-topology-project";
>        rev = "v${version}";

can we move to tag while we're at it?

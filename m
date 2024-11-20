From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q2pro: 3510 -> 0-unstable-2025-01-02
Date: Wed, 20 Nov 2024 22:22:17 +0000
Message-ID: <357496.rc1851057085@nixpkgs.nixlore.dev>
In-Reply-To: <357496.patch.410c4e0f0315@nixpkgs.nixlore.dev>
References: <357496@nixpkgs.nixlore.dev> <357496.patch.410c4e0f0315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357496#discussion_r1851057085
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q2/q2pro/package.nix b/pkgs/by-name/q2/q2pro/package.nix
> @@ -19,33 +19,36 @@
> [...]
>    pname = "q2pro";
> -  version = "3510";
> +  version = "3624"; # git rev-list --count HEAD
>  
>    src = fetchFromGitHub {
>      owner = "skullernet";
>      repo = "q2pro";
> -    rev = "refs/tags/r${version}";

The r{xxxx} tags are not more significant than any other commits in master and shouldn't be considered as a form of releases - https://github.com/skullernet/q2pro/issues/363#issuecomment-2442448224

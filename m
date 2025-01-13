From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.stable-baselines3: 2.4.0 -> 2.4.1-unstable-2025-01-07
Date: Mon, 13 Jan 2025 09:31:05 +0000
Message-ID: <373253.rc1912895782@nixpkgs.nixlore.dev>
In-Reply-To: <373253.patch.617a55ad7994@nixpkgs.nixlore.dev>
References: <373253@nixpkgs.nixlore.dev> <373253.patch.617a55ad7994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373253#discussion_r1912895782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
> @@ -22,14 +22,16 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "DLR-RM";
>      repo = "stable-baselines3";
> -    tag = "v${version}";
> -    hash = "sha256-OFmjAkUS0wrns5CkWjqR7zTjKLVPI/NrpVIKJhLAwYM=";
> +    # tag = "v${version}";

We don't need to leave dead code behind

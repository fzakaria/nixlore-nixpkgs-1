From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] listmonk: 2.5.1 -> 3.0.0
Date: Wed, 06 Mar 2024 17:46:42 +0000
Message-ID: <286523.rc1514916372@nixpkgs.nixlore.dev>
In-Reply-To: <286523.patch.1d399850788f@nixpkgs.nixlore.dev>
References: <286523@nixpkgs.nixlore.dev> <286523.patch.1d399850788f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286523#discussion_r1514916372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/listmonk/package.nix b/pkgs/by-name/li/listmonk/package.nix
> @@ -1,25 +1,17 @@
> [...]
> +  version = "3.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "knadh";
>      repo = "listmonk";
>      rev = "v${version}";
> -    sha256 = "sha256-gCnIblc83CmG1auvYYxqW/xBl6Oy1KHGkqSY/3yIm3I=";
> +    sha256 = "sha256-eNX+2ens+mz2V8ZBHtFFHDVbi64AAiiREElMjh67Dd8=";

This could use hash

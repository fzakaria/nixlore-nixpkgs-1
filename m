From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nom: 2.7.2 -> 2.7.3
Date: Sun, 19 Jan 2025 00:55:47 +0000
Message-ID: <374522.rc1921304771@nixpkgs.nixlore.dev>
In-Reply-To: <374522.patch.4128ae7e609a@nixpkgs.nixlore.dev>
References: <374522@nixpkgs.nixlore.dev> <374522.patch.4128ae7e609a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374522#discussion_r1921304771
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nom/package.nix b/pkgs/by-name/no/nom/package.nix
> @@ -5,13 +5,13 @@
> [...]
>    pname = "nom";
> -  version = "2.7.2";
> +  version = "2.7.3";
>  
>    src = fetchFromGitHub {
>      owner = "guyfedwards";
>      repo = "nom";
>      rev = "v${version}";

rev -> tag

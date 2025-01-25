From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nom: 2.7.2 -> 2.7.3
Date: Sat, 25 Jan 2025 14:44:14 +0000
Message-ID: <374522.rc1929554968@nixpkgs.nixlore.dev>
In-Reply-To: <374522.rc1921304771@nixpkgs.nixlore.dev>
References: <374522@nixpkgs.nixlore.dev> <374522.rc1921304771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374522#discussion_r1929554968
X-GitHub-Login: FliegendeWurst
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

The reason is that you don't want to accidentally fetch a branch with the same name.

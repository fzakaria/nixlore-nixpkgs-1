From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: 17.0.11-b1000.8 -> 17.0.11-b1207.24)
Date: Sat, 25 May 2024 11:04:04 +0000
Message-ID: <314381.rc1614568303@nixpkgs.nixlore.dev>
In-Reply-To: <314381.patch.a49ac84467a3@nixpkgs.nixlore.dev>
References: <314381@nixpkgs.nixlore.dev> <314381.patch.a49ac84467a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314381#discussion_r1614568303
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -39,26 +39,26 @@ let
> [...]
>    version = "${javaVersion}-b${build}";
>  
>    src = fetchFromGitHub {
>      owner = "JetBrains";
>      repo = "JetBrainsRuntime";
>      rev = "jb${version}";
> -    hash = "sha256-PXS8wRF37D9vzeC4CvmB3szFMbt+NRqhQqtPZcbeAO8=";
> +    hash = "";

Missing hash here.

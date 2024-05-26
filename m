From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: 17.0.11-b1000.8 -> 17.0.11-b1207.24)
Date: Sun, 26 May 2024 04:10:05 +0000
Message-ID: <314381.rc1615018181@nixpkgs.nixlore.dev>
In-Reply-To: <314381.rc1614568303@nixpkgs.nixlore.dev>
References: <314381@nixpkgs.nixlore.dev> <314381.rc1614568303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314381#discussion_r1615018181
X-GitHub-Login: Infinidoge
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

I am surprised I completely forgot to fill that in, whoops!

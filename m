From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corretto{11,17,19}: init at 11.0.20.9.1/17.0.8.8.1/19.0.2.7.1
Date: Sun, 05 Nov 2023 06:56:55 +0000
Message-ID: <263736.rc1382518070@nixpkgs.nixlore.dev>
In-Reply-To: <263736.patch.3cd0e6f2d380@nixpkgs.nixlore.dev>
References: <263736@nixpkgs.nixlore.dev> <263736.patch.3cd0e6f2d380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263736#discussion_r1382518070
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -93,6 +93,10 @@ in {
>        ../development/compilers/adoptopenjdk-bin/jdk17-linux.nix
>        ../development/compilers/adoptopenjdk-bin/jdk17-darwin.nix;
>  
> +    corretto11 = callPackage ../development/compilers/corretto/11.nix { };
> +    corretto17 = callPackage ../development/compilers/corretto/17.nix { };
> +    corretto19 = callPackage ../development/compilers/corretto/19.nix { };

Should I move the files into `by-name/co`? OTOH, `openJDK` is also in `development/compilers`.

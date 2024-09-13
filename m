From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: fix editorconfig
Date: Fri, 13 Sep 2024 15:18:00 +0000
Message-ID: <341423.rc1759057383@nixpkgs.nixlore.dev>
In-Reply-To: <341423.rc1757318096@nixpkgs.nixlore.dev>
References: <341423@nixpkgs.nixlore.dev> <341423.rc1757318096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341423#discussion_r1759057383
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/dotnetenv/build-solution.nix b/pkgs/build-support/dotnet/dotnetenv/build-solution.nix
> @@ -31,41 +31,37 @@ stdenv.mkDerivation {
> [...]
> -	    do
> -		windowsPath=$(cygpath --windows $i)
> -		assemblySearchPaths="$assemblySearchPaths;$windowsPath"
> -
> -		addDeps $i
> -	    done
> -	fi
> +    runHook preInstall

Made it one line

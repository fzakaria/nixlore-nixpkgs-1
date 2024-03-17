From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sun, 17 Mar 2024 02:46:39 +0000
Message-ID: <296321.rc1527400646@nixpkgs.nixlore.dev>
In-Reply-To: <296321.rc1527394340@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.rc1527394340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527400646
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/CoreSymbolication/default.nix b/pkgs/os-specific/darwin/CoreSymbolication/default.nix
> @@ -12,15 +18,31 @@ stdenv.mkDerivation {
> [...]
> +      hash = "sha256-+nDX04yY92yVT9KxiAFY2LxKcS7P8JpU539K+YVRqV4=";
>      })
>    ];
>  
> -  makeFlags = [ "PREFIX=$(out)" "CC=${stdenv.cc.targetPrefix}cc" ];
> +  dontBuild = true;
> +
> +  installPhase = ''

Also done

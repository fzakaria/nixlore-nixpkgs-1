From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatsabermodmanager: 0.0.5 -> 0.0.7
Date: Mon, 02 Dec 2024 23:57:20 +0000
Message-ID: <339370.rc1866781202@nixpkgs.nixlore.dev>
In-Reply-To: <339370.rc1866460698@nixpkgs.nixlore.dev>
References: <339370@nixpkgs.nixlore.dev> <339370.rc1866460698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339370#discussion_r1866781202
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beatsabermodmanager/package.nix b/pkgs/by-name/be/beatsabermodmanager/package.nix
> @@ -8,37 +8,34 @@
> [...]
>      fetchSubmodules = true; # It vendors BSIPA-Linux
>    };
>  
> -  dotnet-sdk = with dotnetCorePackages; combinePackages [
> -    sdk_7_0
> -    sdk_6_0
> -  ];
> +  dotnet-sdk =

seems to work, so will do that

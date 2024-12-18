From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vrcadvert: .NET 6 -> .NET 8
Date: Wed, 18 Dec 2024 22:59:24 +0000
Message-ID: <365007.rc1890932592@nixpkgs.nixlore.dev>
In-Reply-To: <365007.rc1890743201@nixpkgs.nixlore.dev>
References: <365007@nixpkgs.nixlore.dev> <365007.rc1890743201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365007#discussion_r1890932592
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcadvert/package.nix b/pkgs/by-name/vr/vrcadvert/package.nix
> @@ -3,25 +3,43 @@
> [...]
> -    rev = "v${version}";
> +    rev = "refs/tags/v${version}";
>      hash = "sha256-noIu5LV0yva94Kmdr39zb0kKXDaIrQ8DIplCj3aTIbQ=";
>    };
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.sdk_8_0;

I misread it in the docs: `dotnet-runtime = dotnetCorePackage.sdk_8_0` :facepalm:

From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: bump dotnet version 7 -> 8
Date: Thu, 31 Oct 2024 04:45:40 +0000
Message-ID: <340611.rc1823767088@nixpkgs.nixlore.dev>
In-Reply-To: <340611.patch.71b36a1b261c@nixpkgs.nixlore.dev>
References: <340611@nixpkgs.nixlore.dev> <340611.patch.71b36a1b261c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340611#discussion_r1823767088
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/openutau/default.nix b/pkgs/applications/audio/openutau/default.nix
> @@ -19,8 +19,8 @@ buildDotnetModule rec {
>      hash = "sha256-HE0KxPKU7tYZbYiCL8sm6I/NZiX0MJktt+5d6qB1A2E=";
>    };
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_7_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_7_0;
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;

If you drop the patch below, you can remove this as `dotnet-sdk` and `dotnet-runtime` are set to .NET 6 in `buildDotnetModule` by default.

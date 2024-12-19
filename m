From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Thu, 19 Dec 2024 08:47:17 +0000
Message-ID: <366067.rc1891372876@nixpkgs.nixlore.dev>
In-Reply-To: <366067.rc1890001948@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev> <366067.rc1890001948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#discussion_r1891372876
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
> @@ -84,8 +86,7 @@ buildDotnetModule rec {
>        ln -s $out/bin/ILSpy $out/Applications/ILSpy.app/Contents/MacOS/ILSpy
>      '';
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_6_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_6_0;
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;

@GGG-KILLER When is it it needed? I thought it's a good practice as an example package from the docs sets `dotnet-runtime` and I got similar reviews from you and maybe other people. Sorry for the noise, just want to understand dotnet with nix better :)

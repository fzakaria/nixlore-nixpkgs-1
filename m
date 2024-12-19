From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Thu, 19 Dec 2024 16:10:33 +0000
Message-ID: <366067.rc1892618699@nixpkgs.nixlore.dev>
In-Reply-To: <366067.rc1889974539@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev> <366067.rc1889974539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#discussion_r1892618699
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alttpr-opentracker/package.nix b/pkgs/by-name/al/alttpr-opentracker/package.nix
> @@ -15,25 +15,30 @@
>    xinput,
>    xorg,
>  }:
> -buildDotnetModule rec {
> +buildDotnetModule (finalAttrs: {
>    pname = "opentracker";

I don't plan to do any changes that could affect anything other than the .NET version in this change, the others are mostly no-op refactors but changing a package name is something the maintainer themselves should do.

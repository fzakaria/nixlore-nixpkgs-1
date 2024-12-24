From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Tue, 24 Dec 2024 09:44:23 +0000
Message-ID: <366067.rc1896602180@nixpkgs.nixlore.dev>
In-Reply-To: <366067.patch.38a5cfb2fbec@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev> <366067.patch.38a5cfb2fbec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#discussion_r1896602180
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspycmd/default.nix b/pkgs/development/tools/ilspycmd/default.nix
> @@ -1,52 +1,59 @@
> [...]
> +  buildDotnetModule,
> +  dotnetCorePackages,
> +  powershell,
> +  autoSignDarwinBinariesHook,
> +  glibcLocales,
>  }:
> -buildDotnetModule rec {
> +buildDotnetModule (finalAttrs: rec {

Did you mean to also remove `finalAttrs` here?

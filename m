From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Thu, 19 Dec 2024 04:15:45 +0000
Message-ID: <366067.rc1891108491@nixpkgs.nixlore.dev>
In-Reply-To: <366067.rc1890000454@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev> <366067.rc1890000454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#discussion_r1891108491
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
> @@ -21,20 +21,22 @@
> [...]
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";
>      sha256 = "cCQy5cSpJNiVZqgphURcnraEM0ZyXGhzJLb5AThNfPQ=";
>    };
>  
>    patches = [
>      # Remove dead nuget package source
>      ./remove-broken-sources.patch

I opted to keep it there to avoid any unwanted changes.
Since I'm not the maintainer I don't want to risk anything.

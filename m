From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: added shell completion scripts
Date: Thu, 28 Mar 2024 04:38:30 +0000
Message-ID: <289753.rc1542299165@nixpkgs.nixlore.dev>
In-Reply-To: <289753.rc1542270416@nixpkgs.nixlore.dev>
References: <289753@nixpkgs.nixlore.dev> <289753.rc1542270416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289753#discussion_r1542299165
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -82,6 +84,11 @@ mkCommon type rec {
>      mv $out/ThirdPartyNotices.txt $out/share/doc/$pname/$version/
>  
>      ln -s $out/dotnet $out/bin/dotnet
> +    # completions snippets taken from https://learn.microsoft.com/en-us/dotnet/core/tools/enable-tab-autocomplete

:+1:  I think we can

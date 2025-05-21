From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Wed, 21 May 2025 15:30:55 +0000
Message-ID: <409110.rc2100592593@nixpkgs.nixlore.dev>
In-Reply-To: <409110.rc2098439973@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev> <409110.rc2098439973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#discussion_r2100592593
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -193,129 +123,53 @@
> [...]
> +    "https://download-mirror.savannah.gnu.org/releases/freetype/"
>    ];
>  
>    # SourceForge
>    sourceforge = [
> +    # TODO: What is the difference? Do we need both?
>      "https://downloads.sourceforge.net/"
>      "https://prdownloads.sourceforge.net/"

Uhh you said this just then:

> However, it seems like they both eventually redirect to prdownload.sourceforge.io

So I assumed `prdownload.sourceforge.io` without the s also is some mirror... Sorry for the confusion.

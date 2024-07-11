From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autotools-language-server: fix evaluation by using python311
Date: Thu, 11 Jul 2024 09:22:20 +0000
Message-ID: <326135.rc1673695787@nixpkgs.nixlore.dev>
In-Reply-To: <326135.rc1672560811@nixpkgs.nixlore.dev>
References: <326135@nixpkgs.nixlore.dev> <326135.rc1672560811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326135#discussion_r1673695787
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotools-language-server/package.nix b/pkgs/by-name/au/autotools-language-server/package.nix
> @@ -1,10 +1,10 @@
>  { lib
> -, python3
> +, python311
>  , fetchFromGitHub
>  , fetchpatch
>  }:

Good idea, thanks.

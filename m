From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprog: 1.2 -> 1.3
Date: Wed, 13 Nov 2024 17:06:45 +0000
Message-ID: <355415.rc1840846517@nixpkgs.nixlore.dev>
In-Reply-To: <355415.rc1839804575@nixpkgs.nixlore.dev>
References: <355415@nixpkgs.nixlore.dev> <355415.rc1839804575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355415#discussion_r1840846517
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -14,12 +14,12 @@
> [...]
> -  version = "1.2";
> +  version = "1.3";
>  
>    src = fetchgit {
>      url = "https://review.sourcearcade.org/flashprog";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-Z09hZ4a/G3DhWCmSkPyKs7ecSFBUfez7IWWxIhH3LyI=";
> +    rev = "9fc7d7bffa587b1ef82d313e4a098f5afe0a17da";

Sorry for that. I did some tests on my local branch before and changed the revision to a pre-release one. After the release I've just updated it to the release commit without thinking about it. I changed it back now.

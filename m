From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: update homepage
Date: Wed, 15 May 2024 17:46:37 +0000
Message-ID: <311803.rc1602030081@nixpkgs.nixlore.dev>
In-Reply-To: <311803.rc1600864043@nixpkgs.nixlore.dev>
References: <311803@nixpkgs.nixlore.dev> <311803.rc1600864043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311803#discussion_r1602030081
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/marktext/default.nix b/pkgs/applications/misc/marktext/default.nix
> @@ -32,7 +32,7 @@ appimageTools.wrapType2 rec {
>  
>    meta = with lib; {
>      description = "A simple and elegant markdown editor, available for Linux, macOS and Windows";
> -    homepage = "https://marktext.app";
> +    homepage = "https://github.com/marktext/marktext";

> I prefer the GitHub URL since it's less likely to break again in the future.

i can understand this, but honestly i feel this could be used for most projects in nixpkgs really. i feel we should just trust upstream here

> Also concerning that https://marktext.cc/ doesn't redirect to the www version.

definitely, and i would recommend making an issue with upstream here. however, as we are linking the www version directly this isn't going to really affect nixpkgs users

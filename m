From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: update homepage
Date: Wed, 15 May 2024 20:50:16 +0000
Message-ID: <311803.rc1602236239@nixpkgs.nixlore.dev>
In-Reply-To: <311803.rc1600864043@nixpkgs.nixlore.dev>
References: <311803@nixpkgs.nixlore.dev> <311803.rc1600864043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311803#discussion_r1602236239
X-GitHub-Login: donovanglover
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

Upstream issue: https://github.com/marktext/marktext/issues/3806

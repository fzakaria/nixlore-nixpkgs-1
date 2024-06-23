From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixinsight: 1.8.9-2-20230920 -> 1.8.9-3-20240619
Date: Sun, 23 Jun 2024 03:32:50 +0000
Message-ID: <262323.rc1649879150@nixpkgs.nixlore.dev>
In-Reply-To: <262323.patch.ff924bfb4637@nixpkgs.nixlore.dev>
References: <262323@nixpkgs.nixlore.dev> <262323.patch.ff924bfb4637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262323#discussion_r1649879150
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pixinsight/default.nix b/pkgs/applications/graphics/pixinsight/default.nix
> @@ -1,18 +1,60 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "pixinsight";
> -  version = "1.8.9-2";
> +  version = "1.8.9-3";
>  
>    src = requireFile rec {

Instead of using `requireFile`, can we fetch the binary directly?

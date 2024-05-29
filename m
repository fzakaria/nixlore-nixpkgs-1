From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-media-sdk: Search ONEVPLRT in /run/opengl-driver/lib
Date: Wed, 29 May 2024 18:20:34 +0000
Message-ID: <315425.rc1619306530@nixpkgs.nixlore.dev>
In-Reply-To: <315425.patch.585be598dfb3@nixpkgs.nixlore.dev>
References: <315425@nixpkgs.nixlore.dev> <315425.patch.585be598dfb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315425#discussion_r1619306530
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-media-sdk/default.nix b/pkgs/development/libraries/intel-media-sdk/default.nix
> @@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    patches = [
> +    # https://github.com/NixOS/nixpkgs/pull/315425

I'd prefer a little snippet of text in addition to the link to get the gist at a glance.

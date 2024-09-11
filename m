From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: update on 2024-09-11
Date: Wed, 11 Sep 2024 16:13:55 +0000
Message-ID: <341146.rc1755113738@nixpkgs.nixlore.dev>
In-Reply-To: <341146.rc1755107678@nixpkgs.nixlore.dev>
References: <341146@nixpkgs.nixlore.dev> <341146.rc1755107678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341146#discussion_r1755113738
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -546,7 +546,6 @@ in
>  
>    neotest  = prev.neotest.overrideAttrs(oa: {
>      # A few tests fail for strange reasons on darwin
> -    doCheck = !stdenv.isDarwin;

Doh... forgot that was the default. I'll test again real quick, then.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wxpython: fix build
Date: Wed, 17 Jul 2024 17:37:17 +0000
Message-ID: <326142.rc1681447077@nixpkgs.nixlore.dev>
In-Reply-To: <326142.patch.441304966497@nixpkgs.nixlore.dev>
References: <326142@nixpkgs.nixlore.dev> <326142.patch.441304966497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326142#discussion_r1681447077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
> @@ -40,11 +41,16 @@
>    six,
>  }:
>  
> +let
> +  waf_2_0_25 = fetchurl {

Is this this waf https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/wa/waf/package.nix ? Can we just use that instead?

From: "Red54" <Red54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndppd: 0.2.5 -> 0.2.5.43
Date: Mon, 04 Nov 2024 02:05:38 +0000
Message-ID: <352258.rc1827126467@nixpkgs.nixlore.dev>
In-Reply-To: <352258.rc1826950880@nixpkgs.nixlore.dev>
References: <352258@nixpkgs.nixlore.dev> <352258.rc1826950880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352258#discussion_r1827126467
X-GitHub-Login: Red54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ndppd/default.nix b/pkgs/applications/networking/ndppd/default.nix
> @@ -1,24 +1,21 @@
> [...]
> +  version = "0.2.5.43";
>  
> -  src = fetchFromGitHub {
> -    owner = "DanielAdolfsson";
> -    repo = "ndppd";
> -    rev = version;
> -    sha256 = "0niri5q9qyyyw5lmjpxk19pv3v4srjvmvyd5k6ks99mvqczjx9c0";
> +  src = fetchurl {

如果我不使用SUSE的链接，世人怎知该版本是经过SUSE验证的版本？
If I don't use the SUSE link, how will the world know that this version is a SUSE-verified version?

From: "Red54" <Red54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndppd: 0.2.5 -> 0.2.5.43
Date: Tue, 05 Nov 2024 07:00:25 +0000
Message-ID: <352258.rc1828825093@nixpkgs.nixlore.dev>
In-Reply-To: <352258.rc1826950880@nixpkgs.nixlore.dev>
References: <352258@nixpkgs.nixlore.dev> <352258.rc1826950880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352258#discussion_r1828825093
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

As mentioned above, if the world can't realize that 0.2.5-unstable-2017-09-20 and 0.2.5.43 are the same version, then the SUSE link is what you need.

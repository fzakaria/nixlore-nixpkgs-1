From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects-legacy: 4.8.7 -> 4.8.7-unstable-2024-09-17
Date: Sun, 12 Jan 2025 17:54:30 +0000
Message-ID: <373241.rc1912501995@nixpkgs.nixlore.dev>
In-Reply-To: <373241.rc1912501514@nixpkgs.nixlore.dev>
References: <373241@nixpkgs.nixlore.dev> <373241.rc1912501514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373241#discussion_r1912501995
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulseeffects-legacy/package.nix b/pkgs/by-name/pu/pulseeffects-legacy/package.nix
> @@ -46,15 +46,15 @@ let
>      zam-plugins # maximizer
>    ];
>  in
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "pulseeffects";
> -  version = "4.8.7";
> +  version = "4.8.7-unstable";

which it's not, because that would be `2024-09-17` --> https://github.com/wwmm/easyeffects/commit/fbe0a724c1405cee624802f381476cf003dfcfa, so please change it to `version = "4.8.7-unstable-2024-09-17";`

From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: 3.5.5 -> 3.5.7
Date: Mon, 13 May 2024 11:19:08 +0000
Message-ID: <310403.rc1598302935@nixpkgs.nixlore.dev>
In-Reply-To: <310403.rc1598147008@nixpkgs.nixlore.dev>
References: <310403@nixpkgs.nixlore.dev> <310403.rc1598147008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310403#discussion_r1598302935
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl/default.nix b/pkgs/games/hmcl/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    src = fetchurl {
>      url = "https://github.com/huanghongxun/HMCL/releases/download/release-${version}/HMCL-${version}.jar";
> -    hash = "sha256-bXZF38pd8I8cReuDNrZzDj1hp1Crk+P26JNiikUCg4g=";
> +    hash = "sha256-ziqcauetWoFn58kBJ0KnqX5CPNC/Sn7DD/Buxdi977I=";
>    };

It's been like that since the first commit that added HMCL: https://github.com/NixOS/nixpkgs/commit/b4395db6756b2872fadbd8060d35a8a2e1f23f5b

We could try switching to build from source, although that is out of scope for this PR which is supposed to be a simple version bump.

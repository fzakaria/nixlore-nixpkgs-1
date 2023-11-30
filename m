From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hybridreverb2: 2.1.2 -> 2.1.2-unstable-2021-12-19
Date: Thu, 30 Nov 2023 08:04:43 +0000
Message-ID: <270612.rc1410287350@nixpkgs.nixlore.dev>
In-Reply-To: <270612.rc1409993407@nixpkgs.nixlore.dev>
References: <270612@nixpkgs.nixlore.dev> <270612.rc1409993407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270612#discussion_r1410287350
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hybridreverb2/default.nix b/pkgs/applications/audio/hybridreverb2/default.nix
> @@ -22,7 +22,8 @@
>  
>  let
>    pname = "HybridReverb2";
> -  version = "2.1.2";
> +  version = "2.1.2+date=2021-12-19";

Changed to `2.1.2-unstable-2021-12-19` according to https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

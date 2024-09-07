From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Sat, 07 Sep 2024 17:07:40 +0000
Message-ID: <340125.rc1748707084@nixpkgs.nixlore.dev>
In-Reply-To: <340125.patch.51dc189cf999@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev> <340125.patch.51dc189cf999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#discussion_r1748707084
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/bin.nix b/pkgs/games/osu-lazer/bin.nix
> @@ -3,26 +3,27 @@
> [...]
>  , appimageTools
> +, makeWrapper
>  }:
>  
>  let
>    pname = "osu-lazer-bin";
> -  version = "2024.817.0";
> +  version = "2024.906.1";

Can you upgrade to 2024.906.2?
https://github.com/ppy/osu/releases/tag/2024.906.2

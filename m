From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-ssh: 0.16.3 -> 0.17.0-unstable-2024-10-15
Date: Thu, 17 Oct 2024 16:11:34 +0000
Message-ID: <348857.rc1805060683@nixpkgs.nixlore.dev>
In-Reply-To: <348857.patch.64ef94693a59@nixpkgs.nixlore.dev>
References: <348857@nixpkgs.nixlore.dev> <348857.patch.64ef94693a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348857#discussion_r1805060683
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-ssh/package.nix b/pkgs/by-name/gu/guile-ssh/package.nix
> @@ -12,22 +11,16 @@
> [...]
> -    hash = "sha256-P29U88QrCjoyl/wdTPZbiMoykd/v6ul6CW/IJn9UAyw=";
> +    rev = "9336580f92f83bb73041c5374b400144a56b4c35";
> +    hash = "sha256-Hwg0xaNSm/SEZfzczjb7o8TJXfzT1mmOk1rJROxahLQ=";
>    };
>  
> -  patches = [
> -    (fetchpatch {
> -      url = "https://github.com/artyom-poptsov/guile-ssh/pull/31/commits/38636c978f257d5228cd065837becabf5da16854.patch";

This might still be needed from what I read on https://github.com/artyom-poptsov/guile-ssh/pull/31, any reason for removing it?

ignore this comment if irrelevant, I don't know much about guile-ssh or guix.

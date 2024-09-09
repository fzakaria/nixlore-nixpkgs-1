From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for FFmpeg 7, round 1
Date: Mon, 09 Sep 2024 12:54:37 +0000
Message-ID: <340640.rc1750207604@nixpkgs.nixlore.dev>
In-Reply-To: <340640.rc1749754249@nixpkgs.nixlore.dev>
References: <340640@nixpkgs.nixlore.dev> <340640.rc1749754249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340640#discussion_r1750207604
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
> @@ -7,18 +7,23 @@
> [...]
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-o3P7oTizO2l2WkB4LormZ/Ses5jZOpgQ1r1zB1Y3Bjs=";
> +    rev = "3e3ceaa958d2f678ecd32f370ae535b923c78d44";
> +    hash = "sha256-0/8YfCU/hptIRNWR9+lYJ+2CVCrtijX+sB8utRCIRNQ=";
>    };
> 
> +  patches = [
> +    # <https://github.com/savonet/liquidsoap/pull/4105>

`<…>` is a much older plaintext convention for delineating links that Markdown adopted; that’s like complaining about `*emphasis*` in a comment. Anyway, I dropped these commits so it doesn’t matter.

From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: 1.10.3 -> 1.10.7
Date: Fri, 08 Dec 2023 15:13:50 +0000
Message-ID: <272763.rc1420628174@nixpkgs.nixlore.dev>
In-Reply-To: <272763.rc1420585168@nixpkgs.nixlore.dev>
References: <272763@nixpkgs.nixlore.dev> <272763.rc1420585168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272763#discussion_r1420628174
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
> @@ -3,6 +3,7 @@
>  , buildPythonApplication
>  , qt5
>  , legendary-gl
> +, orjson

I confused the release with a soon-to-be merged PR. It's not used atm (but will soon be), I'll remove it.

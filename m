From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuvc: clean up & unstable-2020-11-29 -> 0.0.7-unstable-2024-03-05
Date: Tue, 21 Jul 2026 16:57:32 +0000
Message-ID: <422310.rc3624083037@nixpkgs.nixlore.dev>
In-Reply-To: <422310.patch.27b2f9e31473@nixpkgs.nixlore.dev>
References: <422310@nixpkgs.nixlore.dev> <422310.patch.27b2f9e31473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422310#discussion_r3624083037
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libuvc/package.nix b/pkgs/by-name/li/libuvc/package.nix
> @@ -9,13 +9,13 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "libuvc";
>      repo = "libuvc";
> -    rev = "5cddef71b17d41f7e98875a840c50d9704c3d2b2";
> -    sha256 = "0kranb0x1k5qad8rwxnn1w9963sbfj2cfzdgpfmlivb04544m2j7";
> +    rev = "047920bcdfb1dac42424c90de5cc77dfc9fba04d";
> +    hash = "sha256-Ds4N9ezdO44eBszushQVvK0SUVDwxGkUty386VGqbT0=";
>    };

LGTM

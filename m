From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpsl: don't depend on python when we cross compile
Date: Wed, 25 Sep 2024 09:33:27 +0000
Message-ID: <344211.rc1774900176@nixpkgs.nixlore.dev>
In-Reply-To: <344211.patch.a2637a3a4fbd@nixpkgs.nixlore.dev>
References: <344211@nixpkgs.nixlore.dev> <344211.patch.a2637a3a4fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344211#discussion_r1774900176
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
> @@ -12,6 +12,7 @@
>  , python3
>  , buildPackages
>  , publicsuffix-list
> +, enablePython3 ? python3.availableOn stdenv.hostPlatform

Here we go.

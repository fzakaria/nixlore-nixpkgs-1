From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: 0.3.6 -> 0.3.8
Date: Fri, 21 Mar 2025 14:46:12 +0000
Message-ID: <391734.rc2007739212@nixpkgs.nixlore.dev>
In-Reply-To: <391734.patch.7e69ba35c22e@nixpkgs.nixlore.dev>
References: <391734@nixpkgs.nixlore.dev> <391734.patch.7e69ba35c22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391734#discussion_r2007739212
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
> @@ -40,27 +41,19 @@ let
> [...]
> -    # fix segfault when running tests due to missing default Metal devices
> -    (fetchpatch2 {
> -      url = "https://github.com/ggml-org/llama.cpp/commit/acd38efee316f3a5ed2e6afcbc5814807c347053.patch?full_index=1";
> -      stripLen = 1;
> -      extraPrefix = "vendor/llama.cpp/";
> -      hash = "sha256-71+Lpg9z5KPlaQTX9D85KS2LXFWLQNJJ18TJyyq3/pU=";
> -    })
> -  ];

Do we have to have an empty list for `patches` here?

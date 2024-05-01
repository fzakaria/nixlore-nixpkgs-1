From: "einetuer" <einetuer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zls: 0.11.0 -> 0.12.0
Date: Wed, 01 May 2024 22:13:02 +0000
Message-ID: <308248.rc1586879272@nixpkgs.nixlore.dev>
In-Reply-To: <308248.rc1586852735@nixpkgs.nixlore.dev>
References: <308248@nixpkgs.nixlore.dev> <308248.rc1586852735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308248#discussion_r1586879272
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/zls/default.nix b/pkgs/development/tools/language-servers/zls/default.nix
> @@ -1,24 +1,34 @@
> [...]
>      rev = finalAttrs.version;
>      fetchSubmodules = true;
> -    hash = "sha256-WrbjJyc4pj7R4qExdzd0DOQ9Tz3TFensAfHdecBA8UI=";
> +    hash = "sha256-2iVDPUj9ExgTooDQmCCtZs3wxBe2be9xjzAk9HedPNY=";
>    };
>  
> +  langref = fetchurl {
> +    url = "https://raw.githubusercontent.com/ziglang/zig/a685ab1499d6560c523f0dbce2890dc140671e43/doc/langref.html.in";

It is part of the source tree, so propably yes. I'll try tomorrow

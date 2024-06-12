From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-webui: 0.3.2 -> 0.3.3
Date: Wed, 12 Jun 2024 13:56:00 +0000
Message-ID: <319304.rc1636514824@nixpkgs.nixlore.dev>
In-Reply-To: <319304.rc1636506662@nixpkgs.nixlore.dev>
References: <319304@nixpkgs.nixlore.dev> <319304.rc1636506662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319304#discussion_r1636514824
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
> @@ -26,23 +23,6 @@ let
>        };
>      }
>    );
> -
> -  orjson_3_10_3 = orjson.overrideAttrs (

Good idea, job done.

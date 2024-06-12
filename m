From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-webui: 0.3.2 -> 0.3.3
Date: Wed, 12 Jun 2024 13:52:34 +0000
Message-ID: <319304.rc1636506662@nixpkgs.nixlore.dev>
In-Reply-To: <319304.patch.715b4dadb6a0@nixpkgs.nixlore.dev>
References: <319304@nixpkgs.nixlore.dev> <319304.patch.715b4dadb6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319304#discussion_r1636506662
X-GitHub-Login: natsukium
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

Looks good, but it remains a problem in release-24.05. (https://github.com/NixOS/nixpkgs/pull/310576)
I would also like to remove the `curl-cffi` override and backport them.

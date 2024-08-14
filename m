From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPypiLegacy: Pass cacert to enable TLS verification when username/password is used
Date: Wed, 14 Aug 2024 00:04:37 +0000
Message-ID: <333679.rc1716128387@nixpkgs.nixlore.dev>
In-Reply-To: <333679.rc1715329483@nixpkgs.nixlore.dev>
References: <333679@nixpkgs.nixlore.dev> <333679.rc1715329483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333679#discussion_r1716128387
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpypilegacy/default.nix b/pkgs/build-support/fetchpypilegacy/default.nix
> @@ -2,8 +2,9 @@
>  { runCommand
>  , lib
>  , python3
> -}:
> -{
> +, cacert
> +}@pkgs:

Suit yourself. The scope of the name is pretty small, so any argumentation over it from me is bikeshedding.

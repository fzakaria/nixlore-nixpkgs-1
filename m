From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Sun, 28 Jul 2024 09:15:46 +0000
Message-ID: <330477.c2254416158@nixpkgs.nixlore.dev>
In-Reply-To: <330477@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#issuecomment-2254416158
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error:
>        … while querying the derivation named 'gr-ais-2020-08-13'
> [..]
>        error: attribute 'volk' missing
> 
>        at /Users/tko/.cache/nixpkgs-review/pr-330477-6/nixpkgs/pkgs/development/gnuradio-modules/mkDerivation.nix:29:59:
> 
>            28|     # always be needed
>            29|     buildInputs = (args.buildInputs or []) ++ [ unwrapped unwrapped.volk ];
>              |                                                           ^
>            30|   };
> ```

Thanks. At least this error will be fixed now. (will recheck ofborg once more in a while).

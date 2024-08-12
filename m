From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Stockfish update: 16 -> 16.1
Date: Mon, 12 Aug 2024 12:51:59 +0000
Message-ID: <333634.rc1713710827@nixpkgs.nixlore.dev>
In-Reply-To: <333634.rc1713411677@nixpkgs.nixlore.dev>
References: <333634@nixpkgs.nixlore.dev> <333634.rc1713411677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333634#discussion_r1713710827
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/stockfish/default.nix b/pkgs/games/stockfish/default.nix
> @@ -11,29 +11,38 @@ let
> [...]
> +    sha256 = "sha256-xTtjfJgEHF0SQT9Fw/9RLZA0Quh00jrIbihr7IYCm2U=";
>    };
>  
>    postUnpack = ''
>      sourceRoot+=/src
> -    echo ${nnue}
> -    cp "${nnue}" "$sourceRoot/${nnueFile}"
> +    echo ${nnueBig}

I can't think of a reason for keeping it. If the package builds and runs fine, I'd vote to remove it :+1:

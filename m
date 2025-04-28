From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: use fetchYarnBerryDeps
Date: Mon, 28 Apr 2025 12:56:25 +0000
Message-ID: <401777.c2835156011@nixpkgs.nixlore.dev>
In-Reply-To: <401777@nixpkgs.nixlore.dev>
References: <401777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401777#issuecomment-2835156011
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try NIX_PATH=nixpkgs=/path/to/nixpkgs
Because the nixpkgs in your NIX_PATH seems to be too old.

28 Apr 2025 14:14:42 Yurii Izorkin ***@***.***>:

>
>      [Image]*Izorkin* left a comment (NixOS/nixpkgs#401777)[https://github.com/NixOS/nixpkgs/pull/401777#issuecomment-2835047171]
>
>
> Error:
>
> *       error: undefined variable 'yarn-berry_4'
>        at «string»:1:176:
>             1| ***@***.***: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (bundix) (coreutils) (diffutils) (nix-prefetch-github) (gnused) (jq) (yarn-berry_4.yarn-berry-fetcher) ]; } ""
>              |
> *
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/401777#issuecomment-2835047171], or unsubscribe[https://github.com/notifications/unsubscribe-auth/BOHJVHECLVSDWNGZKKGX5XT23YLS7AVCNFSM6AAAAAB33ZIAZCVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDQMZVGA2DOMJXGE].
> You are receiving this because you authored the thread.
> [Tracking image][https://github.com/notifications/beacon/BOHJVHDYAQQNNSXKQYME2ED23YLS7A5CNFSM6AAAAAB33ZIAZCWGG33NNVSW45C7OR4XAZNMJFZXG5LFINXW23LFNZ2KUY3PNVWWK3TUL5UWJTVI7NRQG.gif]
>

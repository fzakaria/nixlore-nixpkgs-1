From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.05] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Sun, 01 Jun 2025 17:58:50 +0000
Message-ID: <409974.c2927624066@nixpkgs.nixlore.dev>
In-Reply-To: <409974@nixpkgs.nixlore.dev>
References: <409974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409974#issuecomment-2927624066
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The broken test is supposedly disabled:
> 
> ```shell
>   disabledTests = lib.optionals stdenv.hostPlatform.isAarch [
>     # Rounding differences
>     "test_float_to_twelths_frac"
>   ];
> ```

I see `isDarwin` in the diff, not `isAarch`.

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/eval: drop process job
Date: Sun, 25 May 2025 17:26:51 +0000
Message-ID: <410852.rc2106260944@nixpkgs.nixlore.dev>
In-Reply-To: <410852.rc2106255408@nixpkgs.nixlore.dev>
References: <410852@nixpkgs.nixlore.dev> <410852.rc2106255408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410852#discussion_r2106260944
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -74,59 +74,24 @@ jobs:
>          run: |
>            nix-build untrusted/ci -A eval.singleSystem \
>              --argstr evalSystem "$MATRIX_SYSTEM" \
> -            --arg chunkSize 10000
> +            --arg chunkSize 10000 \
> +            -o merged

Agreed, done.

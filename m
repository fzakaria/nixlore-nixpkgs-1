From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: run when base branch changed
Date: Mon, 13 Jan 2025 19:40:37 +0000
Message-ID: <372475.rc1913719017@nixpkgs.nixlore.dev>
In-Reply-To: <372475.rc1913646717@nixpkgs.nixlore.dev>
References: <372475@nixpkgs.nixlore.dev> <372475.rc1913646717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372475#discussion_r1913719017
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/edited-base.yml b/.github/workflows/edited-base.yml
> @@ -0,0 +1,46 @@
> [...]
> +    uses: ./.github/workflows/codeowners-v2.yml
> +
> +  eval:
> +    name: Eval
> +    uses: ./.github/workflows/eval.yml
> +    permissions:
> +      pull-requests: write
> +      statuses: write

Correct, if we don't pass them on explicitly, GHA will complain about them missing.

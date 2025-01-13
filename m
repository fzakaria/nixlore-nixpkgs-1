From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: run when base branch changed
Date: Mon, 13 Jan 2025 18:38:07 +0000
Message-ID: <372475.rc1913646717@nixpkgs.nixlore.dev>
In-Reply-To: <372475.r2547496428@nixpkgs.nixlore.dev>
References: <372475@nixpkgs.nixlore.dev> <372475.r2547496428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372475#discussion_r1913646717
X-GitHub-Login: infinisil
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

It's really unfortunate that the permissions need to be duplicated here (and once more in `edited.yml`), but I assume there's no way around that.

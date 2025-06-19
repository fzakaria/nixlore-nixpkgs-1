From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 17:00:23 +0000
Message-ID: <417957.rc2157406106@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156701332@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156701332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2157406106
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
> @@ -2,6 +2,13 @@ name: Lint
> [...]
>    workflow_call:
> +    inputs:
> +      mergedSha:
> +        required: true
> +        type: string
> +      targetSha:
> +        required: true
> +        type: string

Yeah, my reasoning was that those terms are described, with description, in `actions/get-merge-commit` and then only passed through.

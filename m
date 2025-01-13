From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: run when base branch changed
Date: Mon, 13 Jan 2025 18:32:48 +0000
Message-ID: <372475.rc1913641322@nixpkgs.nixlore.dev>
In-Reply-To: <372475.r2547496428@nixpkgs.nixlore.dev>
References: <372475@nixpkgs.nixlore.dev> <372475.r2547496428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372475#discussion_r1913641322
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
> @@ -8,7 +8,7 @@ name: Check that Nix files are formatted
>  
>  on:
>    pull_request_target:
> -    types: [opened, synchronize, reopened, edited]
> +  workflow_call:

These lines should have some generic comment indicating that it's used via `edited-base.yml`

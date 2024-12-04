From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: init get-merge-commit workflow
Date: Wed, 04 Dec 2024 19:17:25 +0000
Message-ID: <361494.rc1870152796@nixpkgs.nixlore.dev>
In-Reply-To: <361494.patch.b5a6aeb5df0e@nixpkgs.nixlore.dev>
References: <361494@nixpkgs.nixlore.dev> <361494.patch.b5a6aeb5df0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361494#discussion_r1870152796
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -58,7 +58,33 @@ Exit codes:
> [...]
> +          ref: ${{ needs.get-merge-commit.outputs.mergedSha }}
> +      - ...
> +```
> +
> +Or, if you want to manually run the script:
> 
>  ```yaml
>  on: pull_request_target

We can get rid of this part.

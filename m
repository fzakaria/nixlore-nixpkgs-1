From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: replace API calls from bash with github-script
Date: Sat, 31 May 2025 13:25:27 +0000
Message-ID: <412659.rc2117836565@nixpkgs.nixlore.dev>
In-Reply-To: <412659.patch.e344fdcc2676@nixpkgs.nixlore.dev>
References: <412659@nixpkgs.nixlore.dev> <412659.patch.e344fdcc2676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412659#discussion_r2117836565
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -87,44 +87,43 @@ jobs:
> [...]
> -
> -          if [[ "$conclusion" != "success" ]]; then
> -            echo "Job was not successful (conclusion: $conclusion), cannot make comparison"
> -            exit 1
> -          fi
> -
> -          echo "targetRunId=$runId" >> "$GITHUB_OUTPUT"
> +        with:

_Much_ better.

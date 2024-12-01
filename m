From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/eval: add markdown of added, removed and changed
Date: Sun, 01 Dec 2024 07:56:32 +0000
Message-ID: <360339.rc1864773196@nixpkgs.nixlore.dev>
In-Reply-To: <360339.patch.0e27bc3f9e23@nixpkgs.nixlore.dev>
References: <360339@nixpkgs.nixlore.dev> <360339.patch.0e27bc3f9e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360339#discussion_r1864773196
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -210,7 +210,7 @@ jobs:
>              --arg beforeResultDir ./baseResult \
>              --arg afterResultDir ./prResult \
>              -o comparison
> -
> +          cat comparison/step-summary.md >> "$GITHUB_STEP_SUMMARY"

Oh, I lost this line somewhere? Thanks for fixing it

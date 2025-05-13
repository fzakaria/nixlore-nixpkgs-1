From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/eval: remove attrs step
Date: Tue, 13 May 2025 04:59:22 +0000
Message-ID: <406266.rc2085920734@nixpkgs.nixlore.dev>
In-Reply-To: <406266.rc2085900167@nixpkgs.nixlore.dev>
References: <406266@nixpkgs.nixlore.dev> <406266.rc2085900167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406266#discussion_r2085920734
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -241,7 +231,7 @@ jobs:
>        - name: Check out Nixpkgs at the base commit
>          uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
>          with:
> -          ref: ${{ needs.attrs.outputs.targetSha }}
> +          ref: ${{ needs.get-merge-commit.outputs.targetSha }}

I think the addition of actionlint was not tested together with this branch. So we need a follow up fix.

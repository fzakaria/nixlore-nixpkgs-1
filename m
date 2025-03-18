From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Tue, 18 Mar 2025 21:59:55 +0000
Message-ID: <391087.rc2002090113@nixpkgs.nixlore.dev>
In-Reply-To: <391087.patch.60b30dd3164e@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev> <391087.patch.60b30dd3164e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#discussion_r2002090113
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/keep-sorted.yml b/.github/workflows/keep-sorted.yml
> @@ -0,0 +1,41 @@
> [...]
> +      - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
> +        with:
> +          ref: ${{ needs.get-merge-commit.outputs.mergedSha }}
> +
> +      - name: Get Nixpkgs revision for nixfmt
> +        run: |
> +          # pin to a commit from nixpkgs-unstable to avoid e.g. building nixfmt
> +          # from staging

```suggestion
          # pin to a commit from nixpkgs-unstable to avoid building keep-sorted from staging
```

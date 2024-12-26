From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/periodic-merge: merge merge-base into haskell-updates
Date: Thu, 26 Dec 2024 14:57:47 +0000
Message-ID: <367709.rc1897967896@nixpkgs.nixlore.dev>
In-Reply-To: <367709.rc1896793758@nixpkgs.nixlore.dev>
References: <367709@nixpkgs.nixlore.dev> <367709.rc1896793758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367709#discussion_r1897967896
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge-haskell-updates.yml b/.github/workflows/periodic-merge-haskell-updates.yml
> @@ -0,0 +1,59 @@
> [...]
> +          target_branch: haskell-updates
> +          github_token: ${{ secrets.GITHUB_TOKEN }}
> +
> +      - name: Comment on failure
> +        uses: peter-evans/create-or-update-comment@71345be0265236311c031f5c7866368bd1eff043 # v4.0.0
> +        if: ${{ failure() }}
> +        with:
> +          issue-number: 105153

Using this PR now.

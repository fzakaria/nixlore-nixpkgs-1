From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Wed, 26 Jun 2024 02:49:56 +0000
Message-ID: <322512.rc1653853334@nixpkgs.nixlore.dev>
In-Reply-To: <322512.patch.d0bebb7d6b86@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev> <322512.patch.d0bebb7d6b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512#discussion_r1653853334
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
> @@ -19,13 +19,18 @@ jobs:
>          with:
>            # pull_request_target checks out the base branch by default
>            ref: refs/pull/${{ github.event.pull_request.number }}/merge
> +      - name: Get Nixpkgs revision for nixfmt
> +        run: |
> +          # pin a commit from nixpkgs-unstable to avoid e.g. building nixfmt

```suggestion
          # pin to a commit from nixpkgs-unstable to avoid e.g. building nixfmt
```

From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Tue, 10 Jun 2025 13:08:14 +0000
Message-ID: <415259.rc2137861587@nixpkgs.nixlore.dev>
In-Reply-To: <415259.patch.a34a22d8b952@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.patch.a34a22d8b952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2137861587
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/dismissed-review.yml b/.github/workflows/dismissed-review.yml
> @@ -0,0 +1,55 @@
> [...]
> +permissions:
> +  pull-requests: write
> +
> +jobs:
> +  # The check-cherry-picks workflow creates review comments,
> +  # that should sometimes be manually dismissed.
> +  # When a CI-generated review is dismissed, this job automatically
> +  # minimizes it, to prevent it from cluttering the PR.

```suggestion
  # The `check-cherry-picks` workflow creates review comments which reviewers are encouraged to manually dismiss if they're not relevant.
  # When a CI-generated review is dismissed, this job automatically minimizes it, preventing it from cluttering the PR.
```

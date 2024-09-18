From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: document review request channels
Date: Wed, 18 Sep 2024 00:31:58 +0000
Message-ID: <342287.rc1764241717@nixpkgs.nixlore.dev>
In-Reply-To: <342287.patch.da59c3163aef@nixpkgs.nixlore.dev>
References: <342287@nixpkgs.nixlore.dev> <342287.patch.da59c3163aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342287#discussion_r1764241717
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -301,6 +301,17 @@ To manually create a backport pull request, follow [the standard pull request pr
> [...]
> +## How to request review of pull requests
> +[pr-review-request]: #how-to-request-review-of-pull-requests
> +
> +Due to the large number of pull requests that need to be handled, some of them may be overlooked by the reviewer, may not receive feedback after completing the requested changes, or may be ignored by committers and remain unmerged for a long time. You can remedy this situation but notifying reviewers and committers through the following channels:
> +
> +- [NixOS Discourse: PRs ready for review](https://discourse.nixos.org/t/prs-ready-for-review/3032) for pull requests not yet receiving any reviews, already approved or made requested changes.
> +
> +- [Matrix Room: Nixpkgs Review Requests](https://matrix.to/#/#review-requests:nixos.org) for pull requests that have been waiting for more than a week in the above situations.

Additional suggestion: Forbid Cc teams for requesting reviews as found in https://github.com/NixOS/nixpkgs/pull/342437

This creates unnecessary overloads on most participants and GitHub servers.

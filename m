From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: fix backport PR title format inconsistency
Date: Fri, 23 Feb 2024 13:12:42 +0000
Message-ID: <288328.rc1500649372@nixpkgs.nixlore.dev>
In-Reply-To: <288328.rc1486501253@nixpkgs.nixlore.dev>
References: <288328@nixpkgs.nixlore.dev> <288328.rc1486501253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288328#discussion_r1500649372
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -298,7 +298,7 @@ To manually create a backport pull request, follow [the standard pull request pr
>  > In the case of squashed or rebased merges, the commit hash will change and the new commits can be found in the merge message at the bottom of the master pull request.
>  
>  - In the pull request description, link to the original pull request to `master`.
> -  The pull request title should include `[YY.MM]` matching the release you're backporting to.
> +  The pull request title should include `[Backport release-YY.MM]` matching the release you're backporting to.

fwiw 404 for 23.05: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+-author%3Aapp%2Fgithub-actions+base%3Arelease-23.05

I agree with @infinisil's suggestion.

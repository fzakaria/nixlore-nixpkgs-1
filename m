From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: fix backport PR title format inconsistency
Date: Fri, 23 Feb 2024 13:40:44 +0000
Message-ID: <288328.rc1500682668@nixpkgs.nixlore.dev>
In-Reply-To: <288328.rc1486501253@nixpkgs.nixlore.dev>
References: <288328@nixpkgs.nixlore.dev> <288328.rc1486501253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288328#discussion_r1500682668
X-GitHub-Login: Kranzes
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

I can see that a lot of them actually have "Backport" in the title too :man_shrugging:

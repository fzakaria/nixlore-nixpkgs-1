From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 12:42:31 +0000
Message-ID: <421104.rc2179955489@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2179955489
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -646,192 +642,200 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
> +Please keep in mind that reviewers always mean well.
>  Their intent is not to denounce your code, they want your code to be as good as it can be.
> -Through their experience, they may also take notice of a seemingly insignificant issues that have caused significant burden before.
> +Through their experience, they may also take notice of a seemingly insignificant issue that has caused problems before.
>  
>  Sometimes however, they can also get a bit carried away and become too perfectionistic.
> -If you feel some of the requests are unreasonable, out of scope, or merely a matter of personal preference, try to nicely remind the reviewers that you may not intend this code to be 100% perfect or that you have different taste in some regards and press them on whether they think that these requests are *critical* to the PR's success.
> +If you feel some of the requests are unreasonable, out of scope, or merely a matter of personal preference, try to nicely remind the reviewers whether these requests are *critical* to the PR's success.

To _"remind whether"_ feels grammatically off.

- Are we suggesting authors remind reviewers to _specify_ whether changes are critical?
- Are we suggesting authors remind reviewers _that_ these changes are not critical?
- Should we simply be suggesting authors _ask_ reviewers whether these changes are critical?

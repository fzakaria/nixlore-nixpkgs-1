From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Fri, 11 Jul 2025 16:17:44 +0000
Message-ID: <421104.rc2201171073@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2200969569@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2200969569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2201171073
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -646,192 +640,200 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
> +If you feel some of the requests are unreasonable, out of scope, or merely a matter of personal preference, try to nicely ask the reviewers whether these requests are *critical* to the PR's success.
>  
> -While we do have a set of [official standards for the Nix community](https://github.com/NixOS/rfcs/), we don't have standards for everything and there are often multiple valid ways to achieve the same goal.
> -Unless there are standards forbidding the patterns used in your code or there are serious technical, maintainability or readability issues with your code, you can insist to keep the code the way you made it and disregard the requests.
> -Please communicate this clearly though; a simple "I prefer it this way and see no major issue with it" can save you a lot of arguing.
> +While we do have a set of [official standards for the Nix community](https://github.com/NixOS/rfcs), we don't have standards for everything and there are often multiple valid ways to achieve the same goal.
> +Unless there are standards forbidding the patterns used in your code or there are serious technical, maintainability or readability issues with your code, you can disregard these requests.
> +Please communicate this clearly though; a simple "I prefer it this way and see no major issue with it" can save a lot of arguing.

> I'm split 50-50 whether this sneaky (and honestly a bit manipulative) change should be added or not.

I'm slightly in favor, so I will do it. I skipped the `with`, though:

> Please communicate this clearly though; a simple "I prefer it this way and see no major issue maintaining it" can save a lot of arguing.

In the end all nits are about increasing maintainability just a tiny bit. So I think it's valid it to put it there.

It also helps to let both parties quickly think about *which* of the two parties will actually maintain it going forward - and then possibly just going *their* way.

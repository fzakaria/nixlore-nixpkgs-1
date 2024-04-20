From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add nixpkgs-merge-bot usage paragraph
Date: Sat, 20 Apr 2024 14:06:46 +0000
Message-ID: <305553.rc1573294877@nixpkgs.nixlore.dev>
In-Reply-To: <305553.patch.299c0dad477f@nixpkgs.nixlore.dev>
References: <305553@nixpkgs.nixlore.dev> <305553.patch.299c0dad477f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305553#discussion_r1573294877
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -331,7 +331,9 @@ Container system, boot system and library changes are some examples of the pull
>  [pr-merge]: #how-to-merge-pull-requests
>  
>  The *Nixpkgs committers* are people who have been given
> -permission to merge.
> +permission to merge. 
> +
> +To streamline autoupdates, leverage the nixpkgs-merge-bot by simply commenting @NixOS/nixpkgs-merge-bot merge if the package resides in pkgs-by-name and the commenter is among the package maintainers. The bot ensures that all ofborg checks, except for darwin, are successfully completed before merging the pull request. Should the checks still be underway, the bot patiently waits for ofborg to finish before attempting the merge again.

```suggestion
To streamline autoupdates, leverage the nixpkgs-merge-bot by simply commenting `@NixOS/nixpkgs-merge-bot merge` if the package resides in `pkgs/by-name` and the commenter is among the package maintainers. The bot ensures that all ofborg checks, except for darwin, are successfully completed before merging the pull request. Should the checks still be underway, the bot patiently waits for ofBorg to finish before attempting the merge again.
```

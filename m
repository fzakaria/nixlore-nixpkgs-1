From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [backport release-24.11] pgadmin: 8.12 -> 9.2
Date: Sun, 06 Apr 2025 17:03:05 +0000
Message-ID: <396379.c2781513627@nixpkgs.nixlore.dev>
In-Reply-To: <396379@nixpkgs.nixlore.dev>
References: <396379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396379#issuecomment-2781513627
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please do the following when manually backporting changes:
> 
>     * cherry-pick with `-x`, which will put the commit reference in the new commit message and allow the "check cherry-picks" job to work.
> 
> 
> This is also documented: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes

Thanks for the pointer. This does not cleanly apply here IMHO, since for pgadmin 9.2 to work, other commits would have to be cherry-picked, too and contaminate the backport (dec961382c44dce1aa70d15431ce468cf681fb76 and cb8f1fa80b7e5aa9da8554e61e8a5c30d5bfd195) 

If you still think I should use  `cherry-pick -x` strategy for all those commits for this pr, let me know

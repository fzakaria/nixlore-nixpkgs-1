From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-23.11] appflowy: 0.3.8. -> 0.5.4
Date: Sun, 14 Apr 2024 16:27:16 +0000
Message-ID: <303905.c2054113729@nixpkgs.nixlore.dev>
In-Reply-To: <303905@nixpkgs.nixlore.dev>
References: <303905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303905#issuecomment-2054113729
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Thanks for the tip, also when I reconsider the whole logic behind cherry-picking changes, it's obvious. I'm just not used to backporting changes, even less manually and thus, I just applied my normal commit/rebase/push workflow I'm using when updating packages. I apologize.
> 
>     2. I'm glade that stable branch exists and feel so every day when my system just updates and boots up straight! Although I'm also grateful to every maintainer that backport updates to stable branch. In other words, If I fully agree with you and think that a stable branch should stay stable, I've checked every condition mentioned in the [doc](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases) and the software I'm backporting didn't have a major update nor breaking changes (I've checked all appflowy release notes before backporting). Therefore, I thought it should be okay, aren't it?

Thats correct and also we are not using any unstable branch of the given package here. Like for example awesomewm has a git branch but it shouldn't be in stable branch of any package and the users have to do it some other way around. Also to agree with @DarkOnion0, this is a very old version of appflowy which doesn't even have basic features like (sync, relation) making it unusable at this version. I agree stable branch needs to be stable but important updates and more up-to-date packages are also important. We should take time and update after it is proven to be stable.

From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Sun, 15 Sep 2024 22:45:20 +0000
Message-ID: <340663.rc1760372564@nixpkgs.nixlore.dev>
In-Reply-To: <340663.rc1759722787@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev> <340663.rc1759722787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663#discussion_r1760372564
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
> @@ -0,0 +1,425 @@
> +#!/usr/bin/env bb

> I know.
> 
> In fact, I've already had the nix-shell shebang. I got rid of it again, because it's inconvenient at this stage of development and makes a bad first impression (arguably worse than having to nix-shell into a thing).
> 
> Also, frankly, at this point in time, I have no interest in this level of improvement. What I'm looking for, right now, are substantial workflows to be implemented, that can actually enable use cases. IOW, the shebang won't make or break the concept, and we are very much in the concept stage right now, where we need to find out if this thing is worth having at all. The shebang is going on the backlog. Please respect.

Where did I disrespected you? I think you didn't gave a good explanation before marking my issue as "solved", this is why I marked it as unsolved, but it is not to disrespected your work.

There is at least one other reviewer that concur to me that `nix-shell` would be a good thing to have here (see the reaction in the original comment).

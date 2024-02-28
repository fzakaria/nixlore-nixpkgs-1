From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `update-lingering` activation script is broken
Date: Wed, 28 Feb 2024 00:42:01 +0000
Message-ID: <283769.c1967976846@nixpkgs.nixlore.dev>
In-Reply-To: <283769@nixpkgs.nixlore.dev>
References: <283769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283769#issuecomment-1967976846
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is hopefully a quick fix, but I don't have the brainwidth right now to implement and properly test it, and likely won't until sometime next week at the earliest.

I know there's been some work on a more comprehensive overhaul over in #261319; I don't know what that's waiting for to be mergeable, but unless it's ready to go now, my preference would be to simply roll back to stop causing problems for people, then roll forward with that change later.

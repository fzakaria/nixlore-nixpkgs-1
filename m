From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.rider: use dotnet-sdk8 for ReSharper
Date: Sat, 30 Nov 2024 18:38:25 +0000
Message-ID: <360480.c2509136772@nixpkgs.nixlore.dev>
In-Reply-To: <360480@nixpkgs.nixlore.dev>
References: <360480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360480#issuecomment-2509136772
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, sorry, missed the fact this is duplicating PRs as a friend contacted me over this on discord and i just went and fixed it before looking... One day i'll learn! But also, the original one doesn't even merge anymore. Not just because of the unwrap: the same dotnet bump happened in https://github.com/NixOS/nixpkgs/commit/2d31028ce6e3993fdace9155069909469becced3 for clion already, which is the other reason the original PR now has merge conflicts.

I honestly don't care which one gets merged, but until merge conflicts on the other one are resolved i'll leave this one open at least as an option. Once merge conflicts are resolved on the other PR, i am happy to just close this one in favor of the original.

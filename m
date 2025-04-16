From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Wed, 16 Apr 2025 12:27:22 +0000
Message-ID: <373107.c2809426374@nixpkgs.nixlore.dev>
In-Reply-To: <373107@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#issuecomment-2809426374
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought I'd attempt to backport this automatically, but I guess there's a conflict.  I'll leave it up to you if you think it's worth it.

I'll open the backport PR soon, a few of my plans on changing how `nugetDeps` and `fetch-deps` work (including getting rid of `overrides.nix` and switch nuget packages to running `autoPatchcil` after fetching instead) hinge on this, so without it, those also cannot be backported and will probably prevent all affected packages from being backported as well.

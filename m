From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Wed, 05 Feb 2025 18:56:50 +0000
Message-ID: <376800.c2637767423@nixpkgs.nixlore.dev>
In-Reply-To: <376800@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#issuecomment-2637767423
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There are still a lot of broken patches. I didn't de-dupe this list, but all of these failed to build.
> 
> I can't look into it right now, but if for all of those the replaceVars is broken, then clearly my testing approach doesn't work.

Ah, could it be that they are all transitively broken on lua/luajit?

That would be because #377017 didn't make it's way to us, yet. And I somehow accidentally committed changes to those files here as well, which doesn't make sense.

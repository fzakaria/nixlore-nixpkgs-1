From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Mon, 05 Aug 2024 18:45:46 +0000
Message-ID: <331355.c2269689086@nixpkgs.nixlore.dev>
In-Reply-To: <331355@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#issuecomment-2269689086
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is that a packaging issue on my end, or do the tests always queue for all systems?
> 
> I'm not 100% sure, but my guess is it's not fully checking metadata before queueing and will just end up doing nothing.

Maybe we can use `meta.hydraPlatforms` for this :thinking: 

EDIT: Nevermind, to quote the docs:

> `meta.hydraPlatforms` defaults to the value of `meta.platforms`. Thus, the only reason to set it is if you want hydra.nixos.org to build the package on a subset of `meta.platforms`, or not at all.

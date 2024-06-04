From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Tue, 04 Jun 2024 13:47:20 +0000
Message-ID: <270372.c2147583279@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2147583279
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Since you're building from source, you should also set `INSTALLATION_METHOD_PACKAGE_MANAGER`. We have an integrated updater that will notify the user about a new version. If you set this compile constant, we will tell the user to update using their package manager.
> > 
> > 
> > [I can't find it in the code](https://github.com/search?q=repo%3ANexus-Mods%2FNexusMods.App%20INSTALLATION_METHOD_PACKAGE_MANAGER&type=code).
> 
> It's in this PR: [Nexus-Mods/NexusMods.App#1530](https://github.com/Nexus-Mods/NexusMods.App/pull/1530)

Typically we wouldn't set environment variables that have no effect on the targeted version.

I don't see any harm in setting it now, or adding a TODO comment referencing the PR. But it won't have any effect until the package is bumped to whatever version that PR lands in.

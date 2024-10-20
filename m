From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: fix darwin
Date: Sun, 20 Oct 2024 20:24:43 +0000
Message-ID: <329653.c2425205130@nixpkgs.nixlore.dev>
In-Reply-To: <329653@nixpkgs.nixlore.dev>
References: <329653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329653#issuecomment-2425205130
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Good job on this @niklaskorz ! Do you want to merge this against `staging-next` or wait that it lands on `master` first and then merge it on `master` ?
> 
> I am fine with both. On the "Nix on macOS" Matrix room I asked what the usual procedure was and @khaneliman answered:
> 
> > If there's a dependency on something in staging/staging-next I don't think it's necessarily wrong to target them if you don't want to wait until it propagates down. I think there's a chance stuff gets ripped out or reverted in those branches, though so it might make sense to wait until it gets to master. Unless, you're more involved in the staging flow.
> 
> But I don't think there is any chance at this point that the new Apple SDK and darwin minimum version hook get removed from `staging-next`, as they were a long time coming before they were merged into staging. And these are the only two things from `staging-next` this PR relies on. Also @emilazy is already aware of the `NIX_CFLAGS_COMPILE` workaround in this PR for the currently disabled `-isysroot`, so she knows where to find and remove it once #349555 progresses.

Ok, let's go for it then :)

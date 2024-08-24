From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTest.nix-upgrade: init
Date: Sat, 24 Aug 2024 20:55:20 +0000
Message-ID: <335672.c2308534970@nixpkgs.nixlore.dev>
In-Reply-To: <335672@nixpkgs.nixlore.dev>
References: <335672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335672#issuecomment-2308534970
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The NixOS upgrade does not use nixos-rebuild switch due to the cost+annoyance of the instantiation needing
> system.includeBuildDependencies.

Would switching to a NixOS specialisation be a viable option?
Those are pre-built, so they don't require realisations to be done in the VM.

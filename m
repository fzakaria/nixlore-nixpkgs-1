From: "Echaleon" <Echaleon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: should `system.autoUpgrade` still exist?
Date: Wed, 09 Oct 2024 02:39:22 +0000
Message-ID: <343996.c2401155704@nixpkgs.nixlore.dev>
In-Reply-To: <343996@nixpkgs.nixlore.dev>
References: <343996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343996#issuecomment-2401155704
X-GitHub-Login: Echaleon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I was writing out a response, I started to backtrack on my above thoughts. I forget to consider that ultimately, this type of thing is **opt-in**, and anyone who chooses to do so, does so at their own discretion. Breakages can happen upgrading manually or automatically, so I guess my point is a bit moot.
> 
> Anyways I realize I'm arguing a nonsensical POV. I don't agree with automatic upgrades, but that's an entirely personal opinion, and it doesn't make sense on a broader scale. Furthermore, the _choice_ to opt into automatic upgrades is ultimately a personal one, and finally, there are realistically no issues an automatic upgrade would have that a manual upgrade wouldn't. If your system is going to break, it will break, and even then, we just get to roll back to a fixed state.
> 
> Closing 👋
> What I was typing, for those curious

In my use case at least, these are on my servers, and I have a small service that runs after the auto upgrade that copies the flake.lock file to a persistent and shared repo after update. As all my servers are running impermanent root by default anyways, in the catastrophic case, I can copy the few persistent directories over, drop my configs in, and copy the last working flake in if the system somehow completely hoses itself. Otherwise they just roll and I don't have to worry about them. I would completely agree that autoUpgrades on the unstable branch is a bad idea though.

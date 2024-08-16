From: "Denperidge" <Denperidge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: Can't declare devices in nixos config unless overrideDevice is false
Date: Fri, 16 Aug 2024 20:57:25 +0000
Message-ID: <326704.c2294243954@nixpkgs.nixlore.dev>
In-Reply-To: <326704@nixpkgs.nixlore.dev>
References: <326704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326704#issuecomment-2294243954
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @Redhawk18 To double check: have you set overrideFolders to false? It is set to true by default, and would as such remove GUI-set shares by default. If you already did/the problem is elsewhere, can you post any relevant logs/output/screenshots/errors?
> 
> The aren't really any logs, the problem is the declarative options don't work on nixos for the client side. I believe I may be telling it to host two server folders? However what I linked made sense when I wrote it.
> 
> I turned off the override and did everything without nix and moved on.

I'll try to replicate the problem. Keep you posted!

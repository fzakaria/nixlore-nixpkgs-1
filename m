From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: add support for repeating settings
Date: Fri, 14 Mar 2025 17:57:02 +0000
Message-ID: <389826.c2725392897@nixpkgs.nixlore.dev>
In-Reply-To: <389826@nixpkgs.nixlore.dev>
References: <389826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389826#issuecomment-2725392897
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @C0Florent Just a minor nitpick: IMO it'd be better to name the PR and the commits in a more generic way, like "add support for repeating settings in config". It's not bound to just "MountPoint", there is also "MakeSymlinks", "MakeDirectories" etc. that would also be affected by this change.
> 
> Sure, I'll make the changes To be honest I already thought of this when writing my commit messages, but I didn't know which alternative to choose; so thanks for suggesting the change
> 
> Since I'm already rewriting history, I might as well squash the two commits together, as they are making the same change. What do you think?
> 
> Edit: If squashing the commits, I wonder how I would indicate that this affects both `nixos/systemd-repart` and `nixos/image/repart`. May or may not be a hint that they should not be squashed together. Still, the question remains for the PR title, how do you properly mark something that affects two scopes like this?

In this case you can leave them as separate commits as they affect files in separate modules. That's how I would do it.
But at the end of the day, what matters is what the maintainers of nixpkgs want, and maybe they don't mind either way.

Also, thanks for the changes and doing everything so quickly!

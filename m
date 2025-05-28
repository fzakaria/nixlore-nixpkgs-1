From: "gignsky" <gignsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/nufetch: init module
Date: Wed, 28 May 2025 21:14:56 +0000
Message-ID: <411780.c2917630981@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780#issuecomment-2917630981
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi - overall I'm very confused as to the point of this PR. I'm aware that this is an attempt to upstream an existing Nufetch project, but shouldn't this be instead incorporated an actual Neofetch module? (Also - Neofetch is not even maintained anymore, so is there any point to this? Why not Fastfetch?)

Hey there, this is my first PR into nixpkgs so forgive me if I ask some dumb questions. You are correct that this is an attempt to upstream github.com/gignsky/nufetch (a flake I wrote to solve an issue another user was having while trying to bash together a neofetch config with nix), I think that is what you mean? 

What do you mean by incorporating this into an actual neofetch module? Are you suggesting that rather than call this nufetch it should just be a module called neofetch? If that is the better approach I am happy to change the names around so that this is the case!

As for neofetch no longer being maintained, while this is true many users including myself still use it and I can imagine that having the ability to extend it via nix would be helpful to more people than just myself. I was also not aware fastfetch existed but will certainly look into it, maybe it needs a module too if it is extensible in a similar way to neofetch, I'll look into that after we get this PR resolved.

Looking into your suggested changes now...

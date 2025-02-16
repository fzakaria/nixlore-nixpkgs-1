From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Sun, 16 Feb 2025 16:00:42 +0000
Message-ID: <378966.c2661498232@nixpkgs.nixlore.dev>
In-Reply-To: <378966@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#issuecomment-2661498232
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > LGTM! Nice work.
> 
> Thank you for the review. I still have this marked as draft/wip as I see that secrets still ended up in the Nix store (debugging this now).

This was a PEBKAC on my part, paths in this case must be quoted so the files don't make it on the store. Module works fine as is and the secrets now aren't in the store!

> > I am still unsure if it's a good idea to make matrixRooms a plain str. Did you see my latest question about that? [#378966 (comment)](https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1938640922).
> 
> I missed that (I wish GitHub had better notifications for these comments) and I see what you mean. Makes sense, I'll implement this!

Implemented this now, thanks for the suggestion, it does look cleaner now.

> 
> > Approved, regardless of your decision there.
> 
> I think this approval will be dismissed once I force push in the future after adding your proposals, but thank you for the early reviews, they really help.

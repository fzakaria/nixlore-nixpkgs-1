From: "Petrusion" <Petrusion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs module should have an option to load pool credentials into the kernel keyring
Date: Fri, 28 Mar 2025 16:24:02 +0000
Message-ID: <393986.c2761846317@nixpkgs.nixlore.dev>
In-Reply-To: <393986@nixpkgs.nixlore.dev>
References: <393986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393986#issuecomment-2761846317
X-GitHub-Login: Petrusion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The mentioned pr was not closed due to merge conflicts but [@ElvishJerricco](https://github.com/ElvishJerricco) mentioned some refactor for pool based configs that should be considered prior.
> 
> For the pr in the state as it was I saw not a chance in getting in merged anyways.

What @ElvishJerricco [said](https://github.com/NixOS/nixpkgs/pull/324918#pullrequestreview-2189374693) was (emphasis added by me):

> Ideally, IMO, we'd have per-pool options for stuff like this, so the key name could be customized per-pool. But **that's a broader refactor** I'd like to do **some day** encompassing more changes than just that, **so we probably shouldn't worry about it here.**

To me that doesn't seem at all like he was saying those refactors need to be done before #324918 was merged.

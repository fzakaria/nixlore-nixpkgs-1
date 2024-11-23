From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Custom tree-sitter grammars broken
Date: Sat, 23 Nov 2024 06:37:42 +0000
Message-ID: <356274.c2495368036@nixpkgs.nixlore.dev>
In-Reply-To: <356274@nixpkgs.nixlore.dev>
References: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274#issuecomment-2495368036
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I ended up solving the problem on my side by getting rid of the neorg overlay since it is no longer needed (Nixvim supports neorg again out of the box).
> 
> 
> 
> To be fair, didnt it always?
> 
> 
> 
> The reason the overlay exists is because the flake is meant to give the most up to date version of the grammars wheras the nixpkgs one is slower to update. But the grammars are already on nixpkgs just maybe not the newest version.
> 
> 
> 
> If there was a bug without the overlay that was fixed by the overlay, it would have been a runtime bug just due to the grammars at the time in nixpkgs being too old.

Neorg in Nixpkgs was [broken](https://github.com/NixOS/nixpkgs/pull/302442) for a long time.

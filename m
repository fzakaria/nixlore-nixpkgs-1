From: "SullivanNagler" <SullivanNagler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: minecraft
Date: Fri, 27 Sep 2024 14:57:05 +0000
Message-ID: <344888.c2379472831@nixpkgs.nixlore.dev>
In-Reply-To: <344888@nixpkgs.nixlore.dev>
References: <344888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344888#issuecomment-2379472831
X-GitHub-Login: SullivanNagler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx for the information and the context.
I've a better understarding now !

> The evaluation error is telling you Minecraft is marked as broken. You've verified that by disabling the broken check and running the game anyway, only to have the game stop working, because it is broken. This is intended behaviour in Nixpkgs: we mark packages that don't work as broken to prevent users from using broken software.
> 
> The comment you found shows it's probably Microsoft breaking things, in which case, there's nothing we can do to patch the game/launcher.
> 
> https://github.com/NixOS/nixpkgs/blob/4c030cf309bffa9cd87336705e96ce941ce977d9/pkgs/games/minecraft/default.nix#L154-L156

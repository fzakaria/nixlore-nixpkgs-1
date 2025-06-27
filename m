From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vintagestory: 1.20.11 -> 1.20.12, improve perf, add dtomvan as maintainer
Date: Fri, 27 Jun 2025 18:44:12 +0000
Message-ID: <414847.c3014059766@nixpkgs.nixlore.dev>
In-Reply-To: <414847@nixpkgs.nixlore.dev>
References: <414847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414847#issuecomment-3014059766
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > When this is merged, will it get a backport to stable? I'm not entirely clear on what the philosophy is for what versions of a video game should be used for Stable in general, but 25.05 is currently still on VS version 1.20.9.
> 
> I think generally as long as a game is moving as fast as vintage story we won't backport. It's kinda inherently "unstable" in so much as the release is stable but the game is still under active development. We would backport to fix a vulnerability or some such though
> 
> If you want the latest version (or at least the latest as quickly as we can update) you'll have to use the nixpkgs-unstable version.
> 
> > Also I wonder if nixpkgs is going package preview versions too (and how it would work with a game going through updates on a fast pace in general)
> 
> I don't think that will happen practically. We don't want to be maintaining two branches at the same time, the maintenance overhead is just too burdensome. But it is relatively trivial to build your own local package if you were so inclined

On another note I do wonder if we can hack dotnet 8 to vintagesupport since dotnet 7 is EOL and marked insecure: This user apparently somehow got to do it
https://www.vintagestory.at/forums/topic/11608-add-net-8-support/?page=2#findComment-61003

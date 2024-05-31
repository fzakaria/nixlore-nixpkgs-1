From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Entire ente.io stack
Date: Fri, 31 May 2024 14:25:53 +0000
Message-ID: <292641.c2142351103@nixpkgs.nixlore.dev>
In-Reply-To: <292641@nixpkgs.nixlore.dev>
References: <292641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292641#issuecomment-2142351103
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Client is blocked by
> 
> ```
> yarn.lock changed, you need to update the fetchYarnDeps hash
> ```
> 
> did some initial work here (mostly copy-pasted from micropad as a reference and because I have no idea how node/npm/yarn work) https://github.com/surfaceflinger/nixpkgs/tree/ente-desktop-init
> 
> unfortunately I don't have much time today for this :/
> 
> We probably can't be lazy and just package prebuilt AppImage because AFAIK museum host is configured build-time.

I tried to make it work as well. 
I was almost able to do it (but I'm not a node / yarn person). 
I checked the package.json there and I was able to build the web part (which is needed for the desktop app).
But the desktop package itself is a problem. When doing the yarn install it's complaining about some version issue on electron-server. I cannot make this part to work unfortunately but I can give the derivation to someone with more skill in building yarn / node in nix.

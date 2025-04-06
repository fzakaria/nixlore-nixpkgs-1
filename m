From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs/gale: can't use it
Date: Sun, 06 Apr 2025 16:16:30 +0000
Message-ID: <396148.c2781496061@nixpkgs.nixlore.dev>
In-Reply-To: <396148@nixpkgs.nixlore.dev>
References: <396148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396148#issuecomment-2781496061
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, [@hustlerone](https://github.com/hustlerone), did the methods above resolve your launching issues?
> 
> _(I myself still can't load mods, but maybe that's just an issue of skill on my part)_
> 
> Or should we have a `.override` option where you can supply your steam binary?

We should have an override, either steam is installed under /run or under /per-user/, it can't be installed anywhere else.

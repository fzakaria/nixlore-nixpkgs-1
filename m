From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Sat, 15 Jun 2024 12:22:53 +0000
Message-ID: <318210.c2169450059@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2169450059
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's weird because `nix-locate libMuseSamplerCoreLib.so` returns nothing... There is:
> 
> [musescore/MuseScore#15562](https://github.com/musescore/MuseScore/issues/15562)
> 
> Which may be related.

~~I've looked into this. The workaround of running `mscore` as `LD_LIBRARY_PATH=/usr/lib mscore` worked. My `LD_LIBRARY_PATH` environment variable is empty. I've also updated to MuseScore `4.3.2`; the issue persists, so it's probably not a version-specific issue. Is yours set to something so it works on your machine? I'd love to know.~~

Edit: I was mistaken, setting the `LD_LIBRARY_PATH=/usr/lib mscore` still doesn't detect Muse Sounds.

From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: allow for user-provided (`.overrideAttrs`) out-of-tree patches to be passed to chromium-unwrapped
Date: Thu, 28 Dec 2023 14:36:02 +0000
Message-ID: <276884.c1871232203@nixpkgs.nixlore.dev>
In-Reply-To: <276884@nixpkgs.nixlore.dev>
References: <276884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276884#issuecomment-1871232203
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC it is possible to override the patches - there should be existing Nixpkgs issues regarding this but unfortunately I always forget the details as I'm not overriding Chromium myself...

This came up frequently enough that I dumped some very minimal information here: https://wiki.nixos.org/wiki/Chromium#Overriding_Chromium
That doesn't use overlays though.

Maybe you could try to find the previous issues regarding this? (but only if it doesn't take too much time as I'm not sure if they've been properly resolved)

AFAIK one can override more or less anything in Nixpkgs (I've seen solutions for much more complex abstractions) but it quickly get's really complex...
If you find a working solution it'd be great if you could add it too the wiki and(/or) report it here.
There might also be useful information on Discourse (+ you could ask there or via Matrix).

> All those derivations are is desperate need of refactoring anyway.

Agreed! Chromium uses powerful abstractions but I find it too komplex as I keep forgetting how it works.

> That's a very unfortunate state of things, considering the importance of the browser role in the modern days of the Internet.

Yeah, definitely... Help is always welcome though ;)

> Are there any thoughts and ideas as to what the final state could/should look like at all?

Not really - I guess the main issue is that we don't know who already overrides Chromium and what functionality is required.

> Or perhaps some of the smaller refactoring steps that can be taken in order to nudge things in the right direction and perhaps resolve the inability to patch things up?

A Chromium refactoring is probably not the best way to get started - I guess it would be best to start with cleanups / regular maintenance before making better changes (also helps getting familiar with the code, learning who to ping, etc.).

From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: allow for user-provided (`.overrideAttrs`) out-of-tree patches to be passed to chromium-unwrapped
Date: Thu, 28 Dec 2023 03:21:06 +0000
Message-ID: <276884.c1870786264@nixpkgs.nixlore.dev>
In-Reply-To: <276884@nixpkgs.nixlore.dev>
References: <276884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276884#issuecomment-1870786264
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your reply @emilylange 

> But this probably ain't happening any time soon, given we are running low chromium maintainers and those that are left don't have much time rn.

That's a very unfortunate state of things, considering the importance of the browser role in the modern days of the Internet.

> All those derivations are is desperate need of refactoring anyway.

I am still in the process of learning Nix ecosystem and what patterns work best and which ones are problematic. However, I plan to dig more as I am gradually setting my system up. Are there any thoughts and ideas as to what the final state could/should look like at all? Or perhaps some of the smaller refactoring steps that can be taken in order to nudge things in the right direction and perhaps resolve the inability to patch things up? I am happy to work on something, but need guidance as to what that could look like.

> You could probably patch nixpkgs out-of-tree locally and whatnot, but this isn't as... let's call it "ergonomic".

I know I can maintain a copy of nixpkgs, but I'd like to very much try and avoid doing so, because that's too much overhead. I will resort back to it if there are no other ways, but would like to first explore some other avenues.

> Can you elaborate on what kind of patches you want to add?

I have a set of things that are only relevant within my homelab environment and wouldn't make sense anywhere else, otherwise I would have tried to push them at least into Gentoo's repos, or perhaps even upstream.

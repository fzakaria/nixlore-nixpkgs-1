From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [broken] livekit-libwebrtc: m114 -> 125-unstable-2025-03-24
Date: Sat, 05 Apr 2025 11:57:43 +0000
Message-ID: <396016.c2780683270@nixpkgs.nixlore.dev>
In-Reply-To: <396016@nixpkgs.nixlore.dev>
References: <396016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396016#issuecomment-2780683270
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why was this closed?
> 
> I cloned nixpkgs on a different laptop to replace the vendored patch with a `fetchpatch`, but I did it with `--depth=1`, so when I force pushed, the resulting branch had no common history with `master` and github closed this
> 
> I just messed up. I'll make a new PR because I can't reopen this one for some reason

If you need to save on bandwidth when cloning nixpkgs, you can give blobless clones a try:

https://github.blog/open-source/git/get-up-to-speed-with-partial-clone-and-shallow-clone/

`git clone --filter=blob:none`

(doesn't work with jujutsu yet, unfortunately)

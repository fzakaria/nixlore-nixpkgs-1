From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Sat, 26 Apr 2025 16:34:40 +0000
Message-ID: <392804.c2832420244@nixpkgs.nixlore.dev>
In-Reply-To: <392804@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#issuecomment-2832420244
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks like a few unrelated changes may have crept in?
> > 
> > EDIT: seems there's merge conflicts still
> 
> this is what `git rebase` done but conflicts are still here lmao

Did you rebase again `master` or `upstream/master`? Did you fetch `upstream` first?

```sh
git fetch upstream
git rebase upstream/master
git push --force-with-lease
```

It's possible auto-resolution messed something up too, but if there's still conflicts it seems more likely you rebased onto an old revision rather than the latest.

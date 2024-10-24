From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: 2.76 -> 2.77
Date: Thu, 24 Oct 2024 23:36:17 +0000
Message-ID: <346289.c2436518697@nixpkgs.nixlore.dev>
In-Reply-To: <346289@nixpkgs.nixlore.dev>
References: <346289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346289#issuecomment-2436518697
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commit message should be just
> 
> `libinput-gestures: 2.76 -> 2.77`
> 
> Remove the `update default.nix` line and force push

@JohnRTitor, I think I've correctly made the change you've requested. This was my first time doing a git amend so please let me know if I missed anything.

I did the following:
git checkout 2edcae5e5d198d2db37572db63a922cbff62d91f
git commit --amend -m "libinput-gestures: 2.76 -> 2.77"
git push --force origin HEAD:master

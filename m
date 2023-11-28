From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.1.66 -> 23.10.1
Date: Tue, 28 Nov 2023 11:57:48 +0000
Message-ID: <264796.rc1407648664@nixpkgs.nixlore.dev>
In-Reply-To: <264796.rc1407584151@nixpkgs.nixlore.dev>
References: <264796@nixpkgs.nixlore.dev> <264796.rc1407584151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264796#discussion_r1407648664
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/patches/skip-formatting-python-code.patch b/pkgs/games/anki/patches/skip-formatting-python-code.patch
> @@ -1,31 +1,21 @@
> -From 104572dc7ebb75061b867158ce3d4311d8cf4594 Mon Sep 17 00:00:00 2001
> -From: Euan Kemp <euank@euank.com>

Those patches were incompatible. I've recreated all patches manually in a local copy of the repository. What you see here is the output of `git format-patch -1 HEAD` (so, technically, the patch *is* created by me). The only thing unchanged is the *idea* of what to change, which I'm *not* trying to take credit for. After all, we track changes to the whole derivation, including patches.

I wonder if it makes sense to just remove the "From" field so as to remove the confusion. I also see people using the output of `git diff` in other packages, instead (only the part starting with `git --diff` remains). Two out of three patches had this form before.

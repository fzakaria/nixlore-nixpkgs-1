From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnome-network-displays:_0.90.5_=E2=86=92_0.92.1?=
Date: Sun, 04 Feb 2024 21:23:28 +0000
Message-ID: <285395.c1925921419@nixpkgs.nixlore.dev>
In-Reply-To: <285395@nixpkgs.nixlore.dev>
References: <285395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285395#issuecomment-1925921419
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that ordering inputs according to their essentially is best.

The problem with this is that it is very subjective. Is `gtk` more important because it provides the UI or `avahi` because it provides the chromecast feature. At least lexicographic is easy to define.

I have other PRs open where the reviewer won't approve because I didn't re-sort all attributes in the file lexicographically. Seems clear that we need a policy on this one.

But as you are the maintainer I will just minimize the diff for now. Until we have a nixpkgs-wide policy maintainers rule. IMHO.

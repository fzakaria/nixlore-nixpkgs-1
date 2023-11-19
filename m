From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Elisp updates
Date: Sun, 19 Nov 2023 20:08:17 +0000
Message-ID: <267871.c1817963573@nixpkgs.nixlore.dev>
In-Reply-To: <267871@nixpkgs.nixlore.dev>
References: <267871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267871#issuecomment-1817963573
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't those two PRs be submitted against staging?

Unneeded.

In the particular case of Emacs Lisp packages, 

1. the "mass rebuild" flags appear just because they are too many
   a. they are auto-generated from ELPA and MELPA package databases, and they are huge
2. they are just a bunch of small files, they have negligible building time
3. they are mostly leaf packages, no other packages depend on them
4. therefore they do not slow down the unstable channels

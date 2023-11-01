From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix run .#jupyter-all` generates errors that make it unusable
Date: Wed, 01 Nov 2023 23:41:52 +0000
Message-ID: <264840.c1789838930@nixpkgs.nixlore.dev>
In-Reply-To: <264840@nixpkgs.nixlore.dev>
References: <264840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264840#issuecomment-1789838930
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jupyter issue here: https://github.com/jupyter/notebook/issues/6974

Incidentally, it seems really hard to git bisect on Nixpkgs `master` branch because it has so many merge commits, even with `--first-parent`. I gave up with 10 steps remaining, after needing to `git bisect skip` like 15 times on some commit where `jupyter-all` doesn't exist. Is there some trick I'm missing?

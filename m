From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.modus-themes-nvim: init at 2023-11-07
Date: Mon, 20 Nov 2023 16:15:37 +0000
Message-ID: <266089.c1819370414@nixpkgs.nixlore.dev>
In-Reply-To: <266089@nixpkgs.nixlore.dev>
References: <266089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266089#issuecomment-1819370414
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I specifically did not do that to avoid merge conflicts.

EDIT: indeed #232078 (implicitly) points out that adding a singular plug-in to `generated.nix` is the end goal. Running `update.py update` is just a work-around.

EDIT2: in case it wasn't clear: the change to `generated.nix` _was_ obtained through `update.py update`, but I made it run on a list of one (the plug-in I am adding) and patched it into `generated.nix` manually.

From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-scan: install missing icons
Date: Sat, 15 Feb 2025 17:32:08 +0000
Message-ID: <381004.c2661016564@nixpkgs.nixlore.dev>
In-Reply-To: <381004@nixpkgs.nixlore.dev>
References: <381004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381004#issuecomment-2661016564
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 it is actually an upstream issue: https://gitlab.gnome.org/GNOME/simple-scan/-/issues/422 https://gitlab.gnome.org/GNOME/simple-scan/-/issues/405

and already fixed on the master branch, the issue was a wrong application id: https://gitlab.gnome.org/GNOME/simple-scan/-/commit/c09a6def153e52494072a36233c7e7b3307b67bf

So the proper fix would have been to backport that patch instead of installing the icons globally, (or rather, I would have hoped this to be a 46.1 release) - I guess your call if you'd prefer a backport of that patch, instead of the current solution?

Sorry for taking your time on this, I should have invested a little bit more time to look into it, but I wasn't aware of the gresource process and how it should have worked, thanks for linking it

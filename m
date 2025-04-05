From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gale: add glib-networking to fix icon loading
Date: Sat, 05 Apr 2025 16:00:02 +0000
Message-ID: <396363.c2780872290@nixpkgs.nixlore.dev>
In-Reply-To: <396363@nixpkgs.nixlore.dev>
References: <396363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396363#issuecomment-2780872290
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have the `gh` cli tool set up you can run `gh pr checkout 396363`

If you don't, you can also just clone my fork of nixpkgs and check out the gale branch.

If you don't want to clone the repo you can also just do
`nix-shell -I nixpkgs=https://github.com/TomaSajt/nixpkgs/archive/gale.zip -p gale`
and run `gale`

This last one is the easiest.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pinentry: drop gtk2"
Date: Sun, 24 Dec 2023 02:23:24 +0000
Message-ID: <276143.c1868416214@nixpkgs.nixlore.dev>
In-Reply-To: <276143@nixpkgs.nixlore.dev>
References: <276143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276143#issuecomment-1868416214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's the default in home-manager:

I am not very amused that we are held back by an out of tree project that is setting bad defaults and not properly forwarding the overrides.

I've opened https://github.com/nix-community/home-manager/pull/4805. Lets see how far we get with that instead of undoing this.

From: "tukanoidd" <tukanoidd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: 0.1.4 -> 0.1.5
Date: Wed, 25 Oct 2023 11:16:15 +0000
Message-ID: <262500.c1779040596@nixpkgs.nixlore.dev>
In-Reply-To: <262500@nixpkgs.nixlore.dev>
References: <262500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262500#issuecomment-1779040596
X-GitHub-Login: tukanoidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one great way to avoid the wait is to checkout the nixos-unstable branch and cherry-pick whatever PR you are interested . Then you `nixos-rebuild -f ~/nixpkgs`

I'm using flakes to configure my system, not sure how i would do it with that setup (at least without being dependant on local copy of nixpkgs). But I also just found out that yazi has a flake as well, so gonna be using that for the forseeable future

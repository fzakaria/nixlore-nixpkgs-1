From: "W95Psp" <W95Psp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sweet Home 3D not starting
Date: Sun, 03 Dec 2023 05:54:19 +0000
Message-ID: <270010.c1837379710@nixpkgs.nixlore.dev>
In-Reply-To: <270010@nixpkgs.nixlore.dev>
References: <270010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270010#issuecomment-1837379710
X-GitHub-Login: W95Psp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got the same issue, and none of the solutions given in #71752 appear to work.
On my side `lspci` says my GPU is `Intel Corporation TigerLake-LP GT2 [Iris Xe Graphics]`.

EDIT: I should mention SH3D 7.02 works fine on my setup

Mmh, I just tried with [nixGL](https://github.com/nix-community/nixGL), and things work just fine (even though I'm on NixOS + `glxinfo` tells me OpenGL is happy)...

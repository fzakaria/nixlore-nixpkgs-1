From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: fix build on GCC 14
Date: Thu, 02 Jan 2025 05:39:54 +0000
Message-ID: <370126.c2567304926@nixpkgs.nixlore.dev>
In-Reply-To: <370126@nixpkgs.nixlore.dev>
References: <370126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370126#issuecomment-2567304926
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @marius851000. It seems like you haven't joined the NixOS org?
> 
> cc @Sirius902 for testing.

`nix run 'github:SigmaSquadron/nixpkgs?ref=push-xqlpmvsuovsw#openmw'` seems to build without issue on `x86_64-linux` and the game works fine, thanks!

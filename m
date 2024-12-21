From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: fix extraArgs shell expansion
Date: Sat, 21 Dec 2024 23:44:43 +0000
Message-ID: <332319.c2558269961@nixpkgs.nixlore.dev>
In-Reply-To: <332319@nixpkgs.nixlore.dev>
References: <332319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332319#issuecomment-2558269961
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question relating to what I see in the release note:
Currently I have the workaround `extraCreateArgs=--exclude-caches` in the preHook

When I update to nixpkgs that has this merged, will it fail?
Requiring me to fix my config?

Or will it silently ignore the option, which in my case is not even as bad as if someone put their entire exclude list in the preHook - I ask just because I see this as something that can definitely happen with how ~~horrible~~ weird bash ~~is~~ can be about it and my lack of understanding of it.

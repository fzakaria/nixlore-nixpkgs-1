From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: can't open trash:///
Date: Fri, 30 May 2025 12:26:05 +0000
Message-ID: <412131.c2922261212@nixpkgs.nixlore.dev>
In-Reply-To: <412131@nixpkgs.nixlore.dev>
References: <412131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412131#issuecomment-2922261212
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anybody using home manager? I've noticed in the past home manager sometimes does not apply desired environment variables on second login. 

I only recently started seeing this problem on my system, around when this commit came out.

This could be related as it directly touches `GIO_EXTRA_MODULES`: https://github.com/nix-community/home-manager/commit/03affdcbf2bf300e5b9dea29daac2f6bf4529cf6

I have not tested whether removing this changes anything.

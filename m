From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hostname-debian: set main program and use in more places
Date: Thu, 10 Jul 2025 14:08:02 +0000
Message-ID: <422282.c3057619306@nixpkgs.nixlore.dev>
In-Reply-To: <422282@nixpkgs.nixlore.dev>
References: <422282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422282#issuecomment-3057619306
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Obviously, it was probably not expected for `wl-copy` to build at all on darwin.
>
> Yes, please limit it to whatever platforms wlroots supports.

It seems like darwin support was intentionally added in [`11fc036` (#224878)](https://github.com/NixOS/nixpkgs/pull/224878/commits/11fc036357c11d5a09d1a8e93c6a62c604febab1).

Maybe @wegank has some insight for when/why wl-clipboard would be needed on darwin?

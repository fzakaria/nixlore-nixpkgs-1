From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: use `symlinkJoin` to make wrapper, able to change original derivation of wrapper
Date: Thu, 25 Jul 2024 17:23:23 +0000
Message-ID: <329591.c2251028471@nixpkgs.nixlore.dev>
In-Reply-To: <329591@nixpkgs.nixlore.dev>
References: <329591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329591#issuecomment-2251028471
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * change function `wrapFish` to overridable `fishWrapper`

What exactly does this achieve? I don't see a motivation for breaking the interface needlessly.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-ld: mark as broken on 32 bit targets
Date: Mon, 27 Nov 2023 13:30:11 +0000
Message-ID: <269919.c1827837148@nixpkgs.nixlore.dev>
In-Reply-To: <269919@nixpkgs.nixlore.dev>
References: <269919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269919#issuecomment-1827837148
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please change the commit subject to `nix-ld: ...`, this way CI triggers automatically for the package.

I'll also call it manually for now though (Edit: I guess there's no point to it, the derivation didn't change, no rebuild necessary :))

@ofborg build nix-ld

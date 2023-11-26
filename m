From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: Init at unstable-2023-10-31
Date: Sun, 26 Nov 2023 21:00:32 +0000
Message-ID: <264517.c1826895202@nixpkgs.nixlore.dev>
In-Reply-To: <264517@nixpkgs.nixlore.dev>
References: <264517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264517#issuecomment-1826895202
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a release upstream, can you please update to that? And it would also be nice to not check in the cargo lock file if possible.

Can do, the lock file is required because of git deps. nix-init did this for me.

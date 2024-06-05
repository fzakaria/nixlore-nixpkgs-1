From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] centrifugo: 5.3.2 -> 5.4.0
Date: Wed, 05 Jun 2024 11:09:22 +0000
Message-ID: <316659.c2149539101@nixpkgs.nixlore.dev>
In-Reply-To: <316659@nixpkgs.nixlore.dev>
References: <316659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316659#issuecomment-2149539101
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think it’s Darwin builders being grumpy, I can reproduce this issue locally on an `aarch64-darwin` machine. The package contains `nixosTests`, so it seems like there is something wrong with cross-compilation in NixOS test infrastructure (at least on that particular commit).

Centrifugo works fine though, so that shouldn’t be a blocker for this backport.

From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Tue, 22 Jul 2025 05:23:45 +0000
Message-ID: <390150.c3101096943@nixpkgs.nixlore.dev>
In-Reply-To: <390150@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#issuecomment-3101096943
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And another tidbit: the commercial Quake3 packages require non-free data files that need to be added to the nix store manually prior to building, so they will of course fail on the build server. That is expected.

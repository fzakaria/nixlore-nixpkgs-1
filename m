From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: log build hooks as they run"
Date: Sun, 10 Mar 2024 14:47:45 +0000
Message-ID: <294625.c1987257669@nixpkgs.nixlore.dev>
In-Reply-To: <294625@nixpkgs.nixlore.dev>
References: <294625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294625#issuecomment-1987257669
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yeah sorry I realized later I misunderstood the issue. Regressing nix-shell -p is definitely a bit of an ouchie. 

There's sneaky stuff that can be done to the logs that can help though, we'll see how that shakes out in the next iteration.

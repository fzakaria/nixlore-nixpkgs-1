From: "S-K-Tiger" <S-K-Tiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexpro: init at 1.2
Date: Sat, 17 May 2025 14:38:18 +0000
Message-ID: <407653.c2888432729@nixpkgs.nixlore.dev>
In-Reply-To: <407653@nixpkgs.nixlore.dev>
References: <407653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407653#issuecomment-2888432729
X-GitHub-Login: S-K-Tiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I didn't use nixpkgs-review correctly; and even after trying things like `nixpkgs-review rev -r ./ -p readexpro {local commit}` it kept complaining the package didn't exist.
So instead I read the workflow files to see how they did it and switched to using `nix-build ./ci -A fmt.check && nix-build ./pkgs/data/fonts/readexpro --keep-going && nix-build ./ci -A parse --keep-going`.
Let me know if you know what I did wrong.

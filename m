From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexpro: init at 1.2
Date: Sat, 17 May 2025 14:46:23 +0000
Message-ID: <407653.c2888436202@nixpkgs.nixlore.dev>
In-Reply-To: <407653@nixpkgs.nixlore.dev>
References: <407653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407653#issuecomment-2888436202
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: new packages need to use the `pkgs/by-name` scheme (so in this case, move `pkgs/data/fonts/readexpro/default.nix` to `pkgs/by-name/re/readexpro/package.nix`). The PR title should also ideally be the same as the main commit (`readexpro: init at 1.2`).

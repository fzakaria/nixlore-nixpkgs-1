From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Thu, 25 Jul 2024 22:12:43 +0000
Message-ID: <324127.c2251489136@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2251489136
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI uses precisely the commit mentioned here to pull nixfmt-rfc-style from:
https://github.com/NixOS/nixpkgs/blob/master/ci/pinned-nixpkgs.json#L2

Using that should pass the check

You can more easily access that by running `nix-shell` in the nixpkgs clone's root (assuming you've rebased on the `master` branch), then using `nixfmt` in that shell

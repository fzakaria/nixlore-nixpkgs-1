From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nixpkgs-staging-bisecter
Date: Thu, 21 Aug 2025 11:56:21 +0000
Message-ID: <324093.c3210291124@nixpkgs.nixlore.dev>
In-Reply-To: <324093@nixpkgs.nixlore.dev>
References: <324093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324093#issuecomment-3210291124
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-staging-bisecter` only supports commands starting by `nix-build`

i think this one is mostly about appending `--dry-run` to commands, making it at least surmountable (as evidenced by their readme example to use this `nixos-rebuild`).

overall tho, perhaps @symphorien would be in a better position to comment here.

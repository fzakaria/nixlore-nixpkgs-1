From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: switch instances of lib.teams.*.members to the new meta.teams attribute
Date: Mon, 21 Apr 2025 05:11:34 +0000
Message-ID: <400458.c2817648103@nixpkgs.nixlore.dev>
In-Reply-To: <400458@nixpkgs.nixlore.dev>
References: <400458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400458#issuecomment-2817648103
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some notable manual changes went to `pkgs/development/haskell-modules/generic-builder.nix`, as the Haskell builder did not support a top-level `teams` attribute.

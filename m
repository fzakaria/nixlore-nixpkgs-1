From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: fix docs on default package
Date: Fri, 20 Jun 2025 19:24:17 +0000
Message-ID: <416806.c2992597060@nixpkgs.nixlore.dev>
In-Reply-To: <416806@nixpkgs.nixlore.dev>
References: <416806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416806#issuecomment-2992597060
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also in immich, which uses the postgresql module package in a few places: https://github.com/NixOS/nixpkgs/blob/08f22084e6085d19bcfb4be30d1ca76ecb96fe54/nixos/modules/services/web-apps/immich.nix#L336

This changed the behavior of 25.05 with the backport, so it may be worth fixing or reverting soon.

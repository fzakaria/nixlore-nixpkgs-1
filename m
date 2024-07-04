From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set home directory parent tree permissions to 0755
Date: Thu, 04 Jul 2024 21:05:27 +0000
Message-ID: <324618.rc1666063088@nixpkgs.nixlore.dev>
In-Reply-To: <324618.patch.e7ab222bf5fc@nixpkgs.nixlore.dev>
References: <324618@nixpkgs.nixlore.dev> <324618.patch.e7ab222bf5fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324618#discussion_r1666063088
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl

We might also want to add a check for this to `nixos/tests/user-home-mode.nix`. (Run with `nix-build -A nixosTests.user-home-mode`.)

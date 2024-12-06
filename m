From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slade, sladeUnstable: Fix and update
Date: Fri, 06 Dec 2024 11:42:21 +0000
Message-ID: <322061.rc1873158735@nixpkgs.nixlore.dev>
In-Reply-To: <322061.patch.ceceb20f1f8a@nixpkgs.nixlore.dev>
References: <322061@nixpkgs.nixlore.dev> <322061.patch.ceceb20f1f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322061#discussion_r1873158735
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/slade/default.nix b/pkgs/games/doom-ports/slade/default.nix

Depends on `freeimage`, which is marked as insecure. It looks like a hard requirement though.

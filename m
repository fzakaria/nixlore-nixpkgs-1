From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Mon, 03 Feb 2025 19:42:02 +0000
Message-ID: <376988.c2631912611@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2631912611
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like nix-darwin has a very similar `nixpkgs` module here:

https://github.com/LnL7/nix-darwin/blob/master/modules/nix/nixpkgs.nix

This will need the same adjustments that I made in this PR here, specifically 0a19371146130c0e2a402fd0c35f8283b0e81910.

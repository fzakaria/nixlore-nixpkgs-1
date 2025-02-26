From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Wed, 26 Feb 2025 22:20:55 +0000
Message-ID: <384099.c2686338221@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2686338221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait a minute, it doesn't do this. In that chain of derivations, there is at least one fixed-output derivation. Overriding `nix` therefore doesn't cause a rebuild of chromium.

I think that is since #281902 where I had the same problem and needed to undo overrides and by splitting fixup-yarn-lock and prefetch-yarn-deps.

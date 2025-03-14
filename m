From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron{,-bin}: add direct support for the NIXOS_OZONE_WL env var, remove treewide duplication
Date: Fri, 14 Mar 2025 21:03:29 +0000
Message-ID: <388063.c2725758881@nixpkgs.nixlore.dev>
In-Reply-To: <388063@nixpkgs.nixlore.dev>
References: <388063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388063#issuecomment-2725758881
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This regresses `NIXOS_OZONE_WL` support in `vscode`, `vscodium`, `wire-desktop` and `tidal-hifi`. Possibly other packages as well.

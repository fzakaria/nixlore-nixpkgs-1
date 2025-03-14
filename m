From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "electron{,-bin}: add direct support for the NIXOS_OZONE_WL env var, remove treewide duplication"
Date: Fri, 14 Mar 2025 21:29:31 +0000
Message-ID: <389943.c2725816013@nixpkgs.nixlore.dev>
In-Reply-To: <389943@nixpkgs.nixlore.dev>
References: <389943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389943#issuecomment-2725816013
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also notable: `pkgs/by-name/gf/gfn-electron/package.nix` changes should probably also be dropped, since it doesn't use our wrapped electron. (It just uses the one copied from `electron.dist` by electron-builder`)

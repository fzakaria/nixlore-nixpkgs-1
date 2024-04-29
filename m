From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stduuid: fix cmake version
Date: Mon, 29 Apr 2024 12:47:26 +0000
Message-ID: <307320.r2028405017@nixpkgs.nixlore.dev>
In-Reply-To: <307320@nixpkgs.nixlore.dev>
References: <307320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307320#pullrequestreview-2028405017
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrate this expression to by-name hierarchy:

1. Move this `default.nix` file to `pkgs/by-name/st/stduuid/package.nix`;
2. Remove the line `stduuid = callPackage ../development/libraries/stduuid { };` from `pkgs/top-level/all-packages.nix`.
3. Make a new commit with the two changes above (no need for a new PR).

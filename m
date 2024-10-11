From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilv: add meson options to include Nix and NixOS specific paths for the default lv2 plugin search
Date: Fri, 11 Oct 2024 18:31:55 +0000
Message-ID: <346713.c2407934757@nixpkgs.nixlore.dev>
In-Reply-To: <346713@nixpkgs.nixlore.dev>
References: <346713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346713#issuecomment-2407934757
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, I think with staging you mean the staging-next branch

I mean the https://github.com/NixOS/nixpkgs/tree/staging not the https://github.com/NixOS/nixpkgs/tree/staging-next branch, you can follow the guide at https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging to rebase the pr.

> running nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD" is not practical on a private machine, its way too much that wants to be build.

Just testing some important reverse decencies should be enough.

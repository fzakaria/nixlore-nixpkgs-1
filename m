From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin: don't assume creation of user
Date: Fri, 19 Jul 2024 21:37:15 +0000
Message-ID: <328042.c2240214791@nixpkgs.nixlore.dev>
In-Reply-To: <328042@nixpkgs.nixlore.dev>
References: <328042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328042#issuecomment-2240214791
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the plethora of force pushes/rebases as I juggle figuring out how git rebase works/how to check for missing `inherits` without pushing (`nix eval .#nixosConfigurations.aer.config.system.build.toplevel --override-input nixpkgs ~/Documents/nixpkgs`) etc.

Everything should be good to merge, assuming there aren't any more edits you'd like

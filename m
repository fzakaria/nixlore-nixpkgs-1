From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.9.5 -> 0.10.0
Date: Thu, 16 May 2024 14:50:01 +0000
Message-ID: <311047.c2115459495@nixpkgs.nixlore.dev>
In-Reply-To: <311047@nixpkgs.nixlore.dev>
References: <311047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311047#issuecomment-2115459495
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any blockers? I am happy to merge.

Not that I am aware of.
The entire [nixvim](https://github.com/nix-community/nixvim) test suite passes succesfully (with the exception of the [neogit](https://github.com/NeogitOrg/neogit) plugin [which master branch does not yet support neovim 0.10](https://github.com/NeogitOrg/neogit/issues/1291).
-> https://github.com/nix-community/nixvim/pull/1529

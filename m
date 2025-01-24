From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: fix darwin SDK lookup
Date: Fri, 24 Jan 2025 17:21:48 +0000
Message-ID: <376427.c2613034174@nixpkgs.nixlore.dev>
In-Reply-To: <376427@nixpkgs.nixlore.dev>
References: <376427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376427#issuecomment-2613034174
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/development/compilers/zig/generic.nix` appears to be completely unused since #314987 but I don't intend to address whether this file should be removed or all three remaining Zig versions can be combined into one package definition in _this_ PR. Instead, I just applied the darwin sandbox fixes to `generic.nix` too.

Edit: This is finalized by #331011

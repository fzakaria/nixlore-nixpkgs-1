From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: fix documentation for `boot.loader.grub.theme`
Date: Mon, 22 Apr 2024 20:37:34 +0000
Message-ID: <305663.r2015761094@nixpkgs.nixlore.dev>
In-Reply-To: <305663@nixpkgs.nixlore.dev>
References: <305663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305663#pullrequestreview-2015761094
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change is good, but this is in the module not the doc dir, so the PR/commit should start with ``nixos/grub:``

For example, ``nixos/grub: fix example for `boot.loader.grub.theme` ``

From: "mjgallag" <mjgallag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: Fix completion generation
Date: Fri, 27 Sep 2024 23:27:34 +0000
Message-ID: <331782.c2380281483@nixpkgs.nixlore.dev>
In-Reply-To: <331782@nixpkgs.nixlore.dev>
References: <331782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331782#issuecomment-2380281483
X-GitHub-Login: mjgallag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to still be failing in same way after this merged, see [`installShellCompletion: installed shell completion file `/nix/store/8cj0mcb2d130xc2fgi76j9f2pz3fhxgl-lima-0.23.2/share/bash-completion/completions/limactl.bash' does not exist or has zero size`](https://nixpkgs-update-logs.nix-community.org/lima-bin/2024-09-21.log).

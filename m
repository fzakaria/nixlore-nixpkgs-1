From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-tab: fix build with clang 16
Date: Thu, 30 Nov 2023 02:38:54 +0000
Message-ID: <271088.r1756537620@nixpkgs.nixlore.dev>
In-Reply-To: <271088@nixpkgs.nixlore.dev>
References: <271088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271088#pullrequestreview-1756537620
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix build --impure --expr 'with (builtins.getFlake "/home/vonfry/repos/nixpkgs").legacyPackages.x86_64-linux; zsh-fzf-tab.override { stdenv = clangStdenv; }'` successes on x86_64-linux.

Reviewed-by: Vonfry <Vonfry@users.noreply.github.com>

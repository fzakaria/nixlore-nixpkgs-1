From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-language-server: use pnpm.fetchDeps instead of node2nix
Date: Fri, 07 Jun 2024 08:20:10 +0000
Message-ID: <317954.c2154336839@nixpkgs.nixlore.dev>
In-Reply-To: <317954@nixpkgs.nixlore.dev>
References: <317954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317954#issuecomment-2154336839
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe add an alias to `pkgs/development/node-packages/aliases.nix`?

Good idea! I didn't know about it (`nix search` doesn't show packages from `nodePackages`, because we don't `recurseIntoAttrs nodejs.pkgs`...).

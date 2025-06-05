From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Thu, 05 Jun 2025 11:58:58 +0000
Message-ID: <413097.c2943902110@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2943902110
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get `nix-instantiate` working with `--strict` (TIL), which enables a shebang-based solution. I believe the single file, simplicity and faster evaluation times (no nix-shell shebang) outweights any benefit a `module-list.nix` presence check would bring.

I fixed two `meta.maintainer` errors in `nixos/` and ran some testing: https://gist.github.com/pbsds/d6d656327abdde6493be172d1185eddf

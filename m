From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Wed, 04 Jun 2025 01:44:15 +0000
Message-ID: <413097.c2938011749@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2938011749
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I improved the logic to support non-lambda modules and to handle missing inputs, now the only eval failures are the two invalid `meta.maintainers`.

Result after running it on all files in module-list.nix:

https://gist.github.com/pbsds/72c02e03b1632baf2d7aa48a63a42267

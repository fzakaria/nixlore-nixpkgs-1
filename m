From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Thu, 05 Jun 2025 10:37:40 +0000
Message-ID: <413097.c2943666594@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2943666594
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An option to drop the bash script could be to do a shell with --argstr, like how the maintainer update script works. But that might be more complexity than is necessary for this...

I use `nix-update -u` exclusively purely because I hate that nix-shell invocation :P 
I am however amenable to use that solution if more people prefer it. But inlining `eval.nix` in `main.sh` as a here-doc is IMO better

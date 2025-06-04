From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Wed, 04 Jun 2025 02:00:43 +0000
Message-ID: <413097.c2938059651@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2938059651
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result after running it on all files in module-list.nix:

I think this broke support for nixos tests.

```
❯ ./ci/eval/compare/get-nixos-module-maintainers/main.sh nixos/tests/firefox.nix
fetching path input 'path:/nix/store/np9j7pd0ckddf59c4jdfj52xq1h0mm2l-source'
ERROR: 'nixos/tests/firefox.nix' is not relative to '/home/hexa/git/nixos/master'

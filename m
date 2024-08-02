From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Fri, 02 Aug 2024 07:01:14 +0000
Message-ID: <313497.c2264704591@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2264704591
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lol lmao, this bug is the reason i consider builtins.getFlake to be unusable (https://git.lix.systems/lix-project/lix/issues/28). we could detect it in the shell script though, since we could look for .git in parent directories or even just abuse `git rev-parse --show-toplevel` to figure out if it's a git repo i guess.

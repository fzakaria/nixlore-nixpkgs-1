From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.octave-kernel: init at 0.36.0
Date: Fri, 13 Dec 2024 02:28:29 +0000
Message-ID: <364327.r2501125709@nixpkgs.nixlore.dev>
In-Reply-To: <364327@nixpkgs.nixlore.dev>
References: <364327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364327#pullrequestreview-2501125709
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It looks like the `nixfmt` checks are [failing](https://github.com/NixOS/nixpkgs/actions/runs/12299947858/job/34326929412?pr=364327). You can fix this by running `nix-shell --command "nixfmt 'pkgs/development/python-modules/octave-kernel/default.nix'"` from the root of the repository

Otherwise LGTM. Feel free to ping in a couple days if there are no other reviews :)

Reviewed-by: getchoo <getchoo@users.noreply.github.com>

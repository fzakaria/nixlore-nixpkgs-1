From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prettier-plugin-toml: drop
Date: Mon, 31 Mar 2025 02:47:14 +0000
Message-ID: <392478.c2764966823@nixpkgs.nixlore.dev>
In-Reply-To: <392478@nixpkgs.nixlore.dev>
References: <392478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392478#issuecomment-2764966823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can repackage both prettier and prettier-plugin-toml using modern tooling: https://github.com/NixOS/nixpkgs/issues/229475
See https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-2080460150 for how to deal with prettier-plugin-toml's lock file.

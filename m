From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbench: 4.8.1 -> 4.9.4, build from source, rename package
Date: Tue, 09 Jan 2024 12:15:27 +0000
Message-ID: <279795.c1882965945@nixpkgs.nixlore.dev>
In-Reply-To: <279795@nixpkgs.nixlore.dev>
References: <279795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279795#issuecomment-1882965945
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks wonderful at a first glance! I think you should go ahead with that rename, making sure to preserve backwards compat using `pkgs/top-level/aliases.nix`. maybe try `by-name` out if you're in the mood, blockbench is a good fit.

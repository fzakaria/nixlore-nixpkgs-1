From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Fri, 14 Mar 2025 15:41:35 +0000
Message-ID: <379091.c2725066972@nixpkgs.nixlore.dev>
In-Reply-To: <379091@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#issuecomment-2725066972
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe we can move foundationdb into `pkgs/by-name` and get rid of the fdbPackages and `foundationdb73`-prefix?

I'd love to, but I don't fully understand why there are separate `foundationdb/cmake.nix` and `foundationdb/python.nix`. I'm by no means opposed to the idea though, feel free to add to the commit series.

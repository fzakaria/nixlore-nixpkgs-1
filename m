From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcegraph amp cli: init at 0.0.17
Date: Wed, 14 May 2025 07:09:32 +0000
Message-ID: <406949.r2839000775@nixpkgs.nixlore.dev>
In-Reply-To: <406949@nixpkgs.nixlore.dev>
References: <406949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406949#pullrequestreview-2839000775
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

please amend the commit to have the name `amp-cli: init at 0.0.17` (and if you do add a maintainer entry, have a separate commit for that as well) - [repo standards](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)

also you'll need to mention the package in `pkgs/top-level/all-packages.nix` for it to be picked up when you try to e.g. `nix shell nixpkgs#amp-cli`.

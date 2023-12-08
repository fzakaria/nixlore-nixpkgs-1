From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-patchelf: add support for __structuredAttrs
Date: Fri, 08 Dec 2023 18:25:02 +0000
Message-ID: <272752.c1847636677@nixpkgs.nixlore.dev>
In-Reply-To: <272752@nixpkgs.nixlore.dev>
References: <272752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272752#issuecomment-1847636677
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, see `pkgs/test/default.nix`, which is just recursive set of packages that get built by Hydra.

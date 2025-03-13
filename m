From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyexpect: init at 1.0.22
Date: Thu, 13 Mar 2025 20:55:22 +0000
Message-ID: <388026.c2722671358@nixpkgs.nixlore.dev>
In-Reply-To: <388026@nixpkgs.nixlore.dev>
References: <388026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388026#issuecomment-2722671358
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> shouldn't this be added under `pkgs/by-name/py/pyexpect/package.nix`?

At first I assumed so too, but similar PRs were not using by-name so I thought there was something about python packages that made them prefer `pkgs/development/python-modules`. Will move if that's not true.

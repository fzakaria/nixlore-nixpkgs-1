From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytado: remove
Date: Wed, 13 Nov 2024 20:38:10 +0000
Message-ID: <355347.c2474736873@nixpkgs.nixlore.dev>
In-Reply-To: <355347@nixpkgs.nixlore.dev>
References: <355347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355347#issuecomment-2474736873
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we risk someone adding back in if the package is on pypy. Please add an entry to `pkgs/top-level/python-aliases.nix`

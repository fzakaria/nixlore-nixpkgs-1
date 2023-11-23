From: "hulr" <hulr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-testinfra: 9.0.0 -> 10.0.0
Date: Thu, 23 Nov 2023 20:58:01 +0000
Message-ID: <267699.c1824896092@nixpkgs.nixlore.dev>
In-Reply-To: <267699@nixpkgs.nixlore.dev>
References: <267699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267699#issuecomment-1824896092
X-GitHub-Login: hulr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because [`python3` is now `python311`](https://github.com/NixOS/nixpkgs/commit/224ea037e4de1c0695d937166cb05ce67a974b76), the salt package is now only built for Python 3.11.
Created PR https://github.com/NixOS/nixpkgs/pull/269496 to fix build on Python 3.10.

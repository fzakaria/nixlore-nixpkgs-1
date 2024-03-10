From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncpg: fix build and bump minimum Python version
Date: Sun, 10 Mar 2024 20:34:47 +0000
Message-ID: <294645.c1987354395@nixpkgs.nixlore.dev>
In-Reply-To: <294645@nixpkgs.nixlore.dev>
References: <294645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294645#issuecomment-1987354395
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it doesn't fail in `python312` and `python311`, but it *does* fail in `python310` and `python39` (and possibly more). I couldn't find a `python310` build of the package in Hydra.

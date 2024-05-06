From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scalene: fix build
Date: Mon, 06 May 2024 15:05:10 +0000
Message-ID: <309533.c2096254064@nixpkgs.nixlore.dev>
In-Reply-To: <309533@nixpkgs.nixlore.dev>
References: <309533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309533#issuecomment-2096254064
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 309533` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python312Packages.scalene
- python312Packages.scalene.dist

  2 packages built:

- scalene (python311Packages.scalene)
- scalene.dist (python311Packages.scalene.dist)

`pynvml` is the failed dependency of the python312 version
[python3.12-pynvml-11.5.0.drv.log](https://github.com/NixOS/nixpkgs/files/15222544/python3.12-pynvml-11.5.0.drv.log)

From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tinygrad: 0.8.0 -> 0.9.0
Date: Thu, 06 Jun 2024 21:15:54 +0000
Message-ID: <316931.c2153421351@nixpkgs.nixlore.dev>
In-Reply-To: <316931@nixpkgs.nixlore.dev>
References: <316931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316931#issuecomment-2153421351
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 316931 --extra-nixpkgs-config '{ rocmSupport = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.tinygrad
- python311Packages.tinygrad.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist

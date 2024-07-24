From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixci: 0.5.0 -> 1.0.0
Date: Wed, 24 Jul 2024 18:54:34 +0000
Message-ID: <329645.c2248698268@nixpkgs.nixlore.dev>
In-Reply-To: <329645@nixpkgs.nixlore.dev>
References: <329645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329645#issuecomment-2248698268
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ofborg-eval` fails because you have added yourself as a maintainer but your name is not in https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix

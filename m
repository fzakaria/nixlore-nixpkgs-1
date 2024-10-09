From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] percona: update packages, init 8.4
Date: Wed, 09 Oct 2024 14:30:08 +0000
Message-ID: <346027.c2402511278@nixpkgs.nixlore.dev>
In-Reply-To: <346027@nixpkgs.nixlore.dev>
References: <346027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346027#issuecomment-2402511278
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can happily report that our [extended test suite](https://github.com/flyingcircusio/fc-nixos/blob/fc-24.11-dev/tests/mysql.nix) passes again after enabling legacy password auth again. So the packages are working fine.

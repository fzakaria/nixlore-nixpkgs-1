From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-server: 2.10.17 -> 2.10.18
Date: Sun, 28 Jul 2024 20:27:50 +0000
Message-ID: <330516.c2254635275@nixpkgs.nixlore.dev>
In-Reply-To: <330516@nixpkgs.nixlore.dev>
References: <330516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330516#issuecomment-2254635275
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330516` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.nats-py
- python311Packages.nats-py.dist
- python312Packages.nats-py
- python312Packages.nats-py.dist

  2 packages built:

- nats-server
- nixpkgs-manual

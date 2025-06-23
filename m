From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: fix cross-compilation
Date: Mon, 23 Jun 2025 17:07:54 +0000
Message-ID: <419322.c2997234506@nixpkgs.nixlore.dev>
In-Reply-To: <419322@nixpkgs.nixlore.dev>
References: <419322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419322#issuecomment-2997234506
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, I have some concerns about having to launch an emulator during build time. Is it a good approach in general? And would  `x86_64-linux` > `x86_64-linux` non-cross build launch it?

Also, is it okay to declare and export env variables like I did? How idiomatic is it? I've seen [`makeFlags`](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-makeFlags), but it only works with Make.

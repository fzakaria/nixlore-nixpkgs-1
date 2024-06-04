From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost-build: build correctly with clang (on FreeBSD)
Date: Tue, 04 Jun 2024 19:20:59 +0000
Message-ID: <317214.c2148237341@nixpkgs.nixlore.dev>
In-Reply-To: <317214@nixpkgs.nixlore.dev>
References: <317214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317214#issuecomment-2148237341
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very interesting. Should this patch contain a !stdenv.isDarwin then?

seems like the safe option.

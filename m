From: "lomenzel" <lomenzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] finamp: 0.9.14-beta -> 0.9.15-beta
Date: Sun, 13 Apr 2025 18:14:57 +0000
Message-ID: <394314.c2800060910@nixpkgs.nixlore.dev>
In-Reply-To: <394314@nixpkgs.nixlore.dev>
References: <394314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394314#issuecomment-2800060910
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on aarch64-linux i get that:

```
~ $ nix run github:DSeeLP/nixpkgs/finamp#finamp
/nix/store/y6gd2v0vh22hii8kfpba86hd5g0rs2xy-finamp-0.9.15-beta/bin/finamp: error while loading shared libraries: libisar.so: cannot open shared object file: No such file or directory
~ $ 

```

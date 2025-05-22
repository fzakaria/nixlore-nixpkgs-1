From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-conduit: 0.9.0 -> 0.10.3
Date: Thu, 22 May 2025 23:07:45 +0000
Message-ID: <409425.c2902821979@nixpkgs.nixlore.dev>
In-Reply-To: <409425@nixpkgs.nixlore.dev>
References: <409425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409425#issuecomment-2902821979
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additional note, this will probably break surrealdb, but a new major release is almost there, which will probably upgrade the rocksdb, so I think that should be fine.
> 
> I don't know other rocksdb dependents so well, first time doing a major upgrade on that, let's see how things go down in practice.

Build surrealdb work on my side.

```
bin/surreal --version
SurrealDB command-line interface and server 2.3.2 for linux on x86_64
```

Also you can see other builds.

And zstd build is ok too.

```
bin/zstd --version 
*** Zstandard CLI (64-bit) v1.5.7, by Yann Collet ***
```

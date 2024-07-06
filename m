From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocksdb: add enableLiburing option
Date: Sat, 06 Jul 2024 06:26:09 +0000
Message-ID: <314945.c2211678989@nixpkgs.nixlore.dev>
In-Reply-To: <314945@nixpkgs.nixlore.dev>
References: <314945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314945#issuecomment-2211678989
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> db863ae6a444 liburing: don't emit extra static libraries

I'm not opposed in principle, but this breaks `ceph` build (verified by testing build with that single change reverted).  Example log: https://hydra.nixos.org/build/265092568/nixlog/2/tail

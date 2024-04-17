From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] coreutils: 9.4 -> 9.5
Date: Wed, 17 Apr 2024 05:35:29 +0000
Message-ID: <299945.c2060388994@nixpkgs.nixlore.dev>
In-Reply-To: <299945@nixpkgs.nixlore.dev>
References: <299945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299945#issuecomment-2060388994
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A test [got broken](https://hydra.nixos.org/build/256064709) with musl?
```
../build-aux/test-driver: line 112: 111212 Aborted                 (core dumped) "$@" >> "$log_file" 2>&1
FAIL: test-canonicalize
```

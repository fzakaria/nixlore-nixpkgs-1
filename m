From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling, xeus-cling: vendor llvm
Date: Sat, 27 Jan 2024 03:59:55 +0000
Message-ID: <283989.c1912966329@nixpkgs.nixlore.dev>
In-Reply-To: <283989@nixpkgs.nixlore.dev>
References: <283989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283989#issuecomment-1912966329
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the official instruction is always to [build in-tree with their own fork of LLVM](https://github.com/root-project/cling/tree/v1.0#building-from-source), and building with llvmPackages_13 is likely broken and unsupported anyway (https://github.com/vgvassilev/cling/issues/230).

Ah I see. Well, we've gotten by with unpatched LLVM 9 so far `¯\_(ツ)_/¯`. IIRC we did that with Cling maintainer blessing but maybe things have changed.

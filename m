From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Wed, 27 Aug 2025 07:15:36 +0000
Message-ID: <413255.c3227055529@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3227055529
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped the use of `NIX_CFLAGS_COMPILE`. This was originally needed when I hadn't yet figured out how to get the libc/libcxx flags from llvmPackages.stdenv, but that was taken care of long time ago. We only needed to add the normal package include directories to drop the variable entirely.

Also verified that 432411 cleanly builds with this PR applied.

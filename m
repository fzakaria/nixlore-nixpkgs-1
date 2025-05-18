From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: use secure_getenv for loading locale archive
Date: Sun, 18 May 2025 22:59:53 +0000
Message-ID: <407951.c2889259117@nixpkgs.nixlore.dev>
In-Reply-To: <407951@nixpkgs.nixlore.dev>
References: <407951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407951#issuecomment-2889259117
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks sensible to me, built `nixosTests.wrappers` on nixos x86_64 + many `pkgsLLVM` packages on aarch64 (the less-normal use-case of glibc).

Sadly there isn't a more specific locale-related nixos test.

From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] libde265: 1.0.12 -> 1.0.14
Date: Sat, 02 Dec 2023 13:17:01 +0000
Message-ID: <271642.r1760872337@nixpkgs.nixlore.dev>
In-Reply-To: <271642@nixpkgs.nixlore.dev>
References: <271642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271642#pullrequestreview-1760872337
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to `release-23.11` for testing, built `passthru.tests` on macos 12 x86_64, nixos x86_64 + `pkgsi686Linux`. Built `passthru.tests.test-corpus-decode` on `pkgsStatic`, `pkgsMusl`, `pkgsLLVM` variants. Built `pkgsCross.aarch64-multiplatform` variant.

Reviewed-by: risicle <risicle@users.noreply.github.com>

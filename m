From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.05] krb5: 1.21.2 -> 1.21.3
Date: Sat, 06 Jul 2024 07:53:33 +0000
Message-ID: <323650.r2161495166@nixpkgs.nixlore.dev>
In-Reply-To: <323650@nixpkgs.nixlore.dev>
References: <323650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323650#pullrequestreview-2161495166
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `passthru.tests`, macos 12 x86_64 & nixos x86_64. Built both `krb5` and `libkrb5` in `pkgsi686Linux`, `pkgsStatic`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform` variants (except `pkgsStatic.krb5` - already broken).

Reviewed-by: risicle <risicle@users.noreply.github.com>

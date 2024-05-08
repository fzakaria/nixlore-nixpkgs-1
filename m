From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbench: Use vendored statically linked libck
Date: Wed, 08 May 2024 21:18:07 +0000
Message-ID: <309564.r2046748366@nixpkgs.nixlore.dev>
In-Reply-To: <309564@nixpkgs.nixlore.dev>
References: <309564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309564#pullrequestreview-2046748366
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

When stacked on #307540, #309884, and #309887 I can confirm that `pkgsLLVM.sysbench`, `pkgsCross.aarch64-multiplatform.sysbench`, and `pkgsCross.aarch64-multiplatform.pkgsLLVM.sysbench` build successfully (on `x86_64`).

Reviewed-by: rrbutani <rrbutani@users.noreply.github.com>

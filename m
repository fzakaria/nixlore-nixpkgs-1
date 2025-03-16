From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] superlu_dist: add support for darwin platform
Date: Sun, 16 Mar 2025 16:18:55 +0000
Message-ID: <390328.c2727525156@nixpkgs.nixlore.dev>
In-Reply-To: <390328@nixpkgs.nixlore.dev>
References: <390328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390328#issuecomment-2727525156
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gfortran on aarch64 platform does not support __float128__, ld will report error of not finding libquadmath , but it is wierd i can build superlu_dist with complex16 enabled on aarch64-linux platform. For now i just disables build with fortran on darwin as what the macport do.

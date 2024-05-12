From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-05-05
Date: Sun, 12 May 2024 07:38:25 +0000
Message-ID: <309297.c2106152308@nixpkgs.nixlore.dev>
In-Reply-To: <309297@nixpkgs.nixlore.dev>
References: <309297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309297#issuecomment-2106152308
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `python311Packages.psycopg2cffi` regressed tests on `x86_64-darwin` (only), blocking a few hundred builds:
 https://hydra.nixos.org/build/258938046/nixlog/3/tail
 maintainer: @lovesegfault

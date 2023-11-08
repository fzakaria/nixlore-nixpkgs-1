From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmt32emu: 2.7.0 -> 2.7.1
Date: Wed, 08 Nov 2023 16:56:06 +0000
Message-ID: <265574.r1720843470@nixpkgs.nixlore.dev>
In-Reply-To: <265574@nixpkgs.nixlore.dev>
References: <265574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265574#pullrequestreview-1720843470
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Untested, but only has one change: https://github.com/munt/munt/commit/6d68fbb84b018df495fafa3e154e4ba1ffbfd0df

> Fixed initialisation of ROMInfo objects which caused crashes of client
> applications when accessing the static ROM data. Currently, only builds
> with clang-17.0 are affected which is used in MSYS2 environment.

Change looks fine. 23.05 doesn't have llvm17 so no need to backport.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>

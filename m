From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Wed, 03 Apr 2024 05:28:00 +0000
Message-ID: <298388.c2033558931@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2033558931
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are some dynamic checks in rocprim (at least in 5.5 and later). I added [a patch](https://salsa.debian.org/rocm-team/rocprim/-/blob/debian/5.7.1-2/debian/patches/arch-conversion-macro.patch) to allow users to opt-in at compile time to treating gfx1031 through gfx1036 as gfx1030; and gfx902, gfx909, and gfx90c as gfx900.

Patch has been included. Thanks for the catch!

From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: fix clang-19 build
Date: Thu, 02 Jan 2025 11:29:15 +0000
Message-ID: <370176.c2567632631@nixpkgs.nixlore.dev>
In-Reply-To: <370176@nixpkgs.nixlore.dev>
References: <370176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370176#issuecomment-2567632631
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scarily, the code includes a full copy of `complex.h` from GCC 3.5! Do you happen to know if the code was actually using `Lcomplex.h`'s definition of `complex` instead of the standard library's? I think it's worth checking, but if you don't have the time I can do it later.

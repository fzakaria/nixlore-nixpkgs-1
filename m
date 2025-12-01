From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.powernv.boost
Date: Mon, 01 Dec 2025 11:24:43 +0000
Message-ID: <382179.c3596006329@nixpkgs.nixlore.dev>
In-Reply-To: <382179@nixpkgs.nixlore.dev>
References: <382179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382179#issuecomment-3596006329
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like upstream fixed this in 1.89?  https://github.com/boostorg/charconv/pull/278 /   https://github.com/boostorg/charconv/commit/3554bc1008cd27e3f0918e1cea1d55959ad28906

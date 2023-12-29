From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcxx-{15,16,etc} segfault when multiple libcxx loaded
Date: Fri, 29 Dec 2023 11:36:09 +0000
Message-ID: <269548.c1871976913@nixpkgs.nixlore.dev>
In-Reply-To: <269548@nixpkgs.nixlore.dev>
References: <269548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269548#issuecomment-1871976913
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This really looks like an impurity bug. I only get this on a 11.7 machine, but not 10.14.6.

I found some interesting discussion in https://trac.macports.org/ticket/62426. The `DYLD_INSERT_LIBRARIES` workaround that was mentioned there works for me.

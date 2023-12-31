From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcxx-{15,16,etc} segfault when multiple libcxx loaded
Date: Sun, 31 Dec 2023 21:28:07 +0000
Message-ID: <269548.c1873040360@nixpkgs.nixlore.dev>
In-Reply-To: <269548@nixpkgs.nixlore.dev>
References: <269548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269548#issuecomment-1873040360
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I get on macOS 14. The format is a bit different probably because dyld rewrite that was introduced in macOS 13. It’s mapping the system libc++ but only binding symbols from the nixpkgs libc++.

https://gist.github.com/reckenrode/57e13032286cb71766c92ca6721487c1

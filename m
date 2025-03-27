From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vhba
Date: Thu, 27 Mar 2025 11:39:16 +0000
Message-ID: <393534.c2757734349@nixpkgs.nixlore.dev>
In-Reply-To: <393534@nixpkgs.nixlore.dev>
References: <393534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393534#issuecomment-2757734349
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already [fixed upstream](https://sourceforge.net/p/cdemu/bugs/142/) and I successfully [tested the fix](https://github.com/bendlas/nixpkgs/commit/88f75643c46247c37326b9055727581682723888) but it seems to not be released yet.

We could switch to the unreleased version, but I'll try pinging upstream first ...

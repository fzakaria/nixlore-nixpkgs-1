From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdas: init at 0.2.1
Date: Sat, 11 Jan 2025 10:11:50 +0000
Message-ID: <366785.c2585192610@nixpkgs.nixlore.dev>
In-Reply-To: <366785@nixpkgs.nixlore.dev>
References: <366785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366785#issuecomment-2585192610
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucasew Thanks for the review. I disabled python 3.13 then for `xinterp`. It is anyway already disabled for `numba` which is a dependency of `xdas`. I hope that python 3.13 will be supported later by those deps.

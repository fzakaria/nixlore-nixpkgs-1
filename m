From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtypec: init at 0.6.1
Date: Wed, 29 Nov 2023 00:51:05 +0000
Message-ID: <270763.c1831018953@nixpkgs.nixlore.dev>
In-Reply-To: <270763@nixpkgs.nixlore.dev>
References: <270763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270763#issuecomment-1831018953
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the `cd` tip, to clarify, I do want to build the actual lib too. It'd probably be appropriate for this package to have `out` and `bin` as outputs.

>There should be some cmake options controlling the rpath handling behavior,

:thinking: hmm, ok, that gives me something to (rip)grep for anyway. Thanks @NickCao

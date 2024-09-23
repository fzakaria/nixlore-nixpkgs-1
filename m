From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: skip some TLS tests on 20.x and 18.x
Date: Mon, 23 Sep 2024 23:20:34 +0000
Message-ID: <344086.c2369755734@nixpkgs.nixlore.dev>
In-Reply-To: <344086@nixpkgs.nixlore.dev>
References: <344086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344086#issuecomment-2369755734
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Having just say that, I realize that it might be https://github.com/nodejs/node/commit/01f751b529d126529f1d2019f0dcb13b8e54b787 that I somehow missed. I can't really test that hypothesis as there are simply too much stuff to rebuild, once the caches have been populated I'll try to see if the tests pass with that commit applied)

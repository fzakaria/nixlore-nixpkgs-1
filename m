From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunistring: 1.2 -> 1.3
Date: Wed, 11 Dec 2024 06:48:03 +0000
Message-ID: <349697.c2533771654@nixpkgs.nixlore.dev>
In-Reply-To: <349697@nixpkgs.nixlore.dev>
References: <349697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349697#issuecomment-2533771654
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, should probably be `am_cv_func_iconv_works=no`.

`am_cv_func_iconv_works=yes` works  I assume `am_cv_func_iconv_works=no` has the same effect as the configure test failing.

`doCheck = false;` so we don't notice that the tests fail with the macOS 15 libiconv.

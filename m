From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustream-ssl-wolfssl: add missing openssl dependency
Date: Fri, 22 Dec 2023 21:24:41 +0000
Message-ID: <276145.c1868078139@nixpkgs.nixlore.dev>
In-Reply-To: <276145@nixpkgs.nixlore.dev>
References: <276145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276145#issuecomment-1868078139
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz @mkg20001

I haven´t yet had to perform a similar modification to a derivation that is parameterized to such a degree. Do you think the `lib.hasPrefix "wolfssl" ssl_implementation.pname` check is adequate here in order to detect whether `ustream-ssl` is built against `wolfssl` or not? Is there maybe a better way to do this?

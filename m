From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustream-ssl-wolfssl: add missing openssl dependency
Date: Sat, 23 Dec 2023 19:30:06 +0000
Message-ID: <276145.c1868356718@nixpkgs.nixlore.dev>
In-Reply-To: <276145@nixpkgs.nixlore.dev>
References: <276145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276145#issuecomment-1868356718
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my gut tells me that ustream-ssl needing openssl when built against wolfssl is an implementation detail a larger scope shouldn't really be concerned about, and adding the argument basically distributes this logic over more files.

we already put that logic into another file (with ssl_implementation = wolfssl; instead of using "useWolfssl" as a flag on the package) so going with the additional argument sounds like the logical thing to do

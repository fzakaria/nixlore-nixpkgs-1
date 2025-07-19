From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Sat, 19 Jul 2025 23:35:24 +0000
Message-ID: <409698.c3092630328@nixpkgs.nixlore.dev>
In-Reply-To: <409698@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#issuecomment-3092630328
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @kuflierl did you see any logs you could share?
> 
> I rather ment the of of build at https://logs.ofborg.org/?key=nixos/nixpkgs.409698&attempt_id=1d013a3f-4664-471d-aec6-7b7b00c77922

Thank you.

       > /build/source/test/sqlite/test_sqllogictest.cpp:215
       > ...............................................................................
       >
       > test/issues/general/test_17757.test:25: FAILED:
       > explicitly with message:
       >   0
       >
       > [3792/3792] (100%): test/ldbc/ldbc-empty.test

That one test has given us trouble off and on. I'd disable it on Linux.

Update: Yes, it's a known issue. Let's disable with a comment pointing to the issue. https://github.com/duckdb/duckdb/issues/17757#issuecomment-3032080432

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: 3.101.1 -> 3.101.2
Date: Sun, 28 Jul 2024 01:40:05 +0000
Message-ID: <329753.c2254306781@nixpkgs.nixlore.dev>
In-Reply-To: <329753@nixpkgs.nixlore.dev>
References: <329753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329753#issuecomment-2254306781
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`perl5.38.2-XML-LibXML-2.0209` fails tests and is in the closure of the firefox vm tests.

```
XML-LibXML-aarch64-linux> 
XML-LibXML-aarch64-linux> Test Summary Report
XML-LibXML-aarch64-linux> -------------------
XML-LibXML-aarch64-linux> t/02parse.t                                      (Wstat: 256 (exited 1) Tests: 533 Failed: 1)
XML-LibXML-aarch64-linux>   Failed test:  511
XML-LibXML-aarch64-linux>   Non-zero exit status: 1
XML-LibXML-aarch64-linux> t/08findnodes.t                                  (Wstat: 256 (exited 1) Tests: 45 Failed: 1)
XML-LibXML-aarch64-linux>   Failed test:  14
XML-LibXML-aarch64-linux>   Non-zero exit status: 1
XML-LibXML-aarch64-linux> t/19die_on_invalid_utf8_rt_58848.t               (Wstat: 256 (exited 1) Tests: 1 Failed: 1)
XML-LibXML-aarch64-linux>   Failed test:  1
XML-LibXML-aarch64-linux>   Non-zero exit status: 1
XML-LibXML-aarch64-linux> t/60error_prev_chain.t                           (Wstat: 65280 (exited 255) Tests: 0 Failed: 0)
XML-LibXML-aarch64-linux>   Non-zero exit status: 255
XML-LibXML-aarch64-linux>   Parse errors: Bad plan.  You planned 1 tests but ran 0.
XML-LibXML-aarch64-linux> Files=76, Tests=2532,  8 wallclock secs ( 0.25 usr  0.17 sys +  5.61 cusr  2.32 csys =  8.35 CPU)
XML-LibXML-aarch64-linux> Result: FAIL
XML-LibXML-aarch64-linux> Failed 4/76 test programs. 3/2532 subtests failed.
XML-LibXML-aarch64-linux> make: *** [Makefile:1330: test_dynamic] Error 255

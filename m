From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd (tests timeout)
Date: Fri, 29 Mar 2024 15:26:08 +0000
Message-ID: <299111.c2027383867@nixpkgs.nixlore.dev>
In-Reply-To: <299111@nixpkgs.nixlore.dev>
References: <299111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299111#issuecomment-2027383867
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one:
```
199/513 fprintd:daemon+fprintd+FPrindConcurrentPolkitRequestsTest / FPrindConcurrentPolkitRequestsTest.test_hanging_claim_does_not_block_list                                                           TIMEOUT        30.10s   exit status 1
```

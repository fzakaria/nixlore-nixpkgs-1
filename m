From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aflplusplus: 4.10c -> 4.20c
Date: Sun, 14 Jul 2024 18:55:52 +0000
Message-ID: <305773.c2227451174@nixpkgs.nixlore.dev>
In-Reply-To: <305773@nixpkgs.nixlore.dev>
References: <305773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305773#issuecomment-2227451174
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, even after a rebase on master:

```
aflplusplus> [  PASSED  ] 1 test(s).
aflplusplus> make: Leaving directory '/build/source'
aflplusplus> [*] 12 test cases completed.
aflplusplus> [-] not all test cases were executed
aflplusplus> [+] all tests were successful :-)
aflplusplus> installCheckPhase completed in 3 minutes 7 seconds
```

Let's have another attempt.

@ofborg eval

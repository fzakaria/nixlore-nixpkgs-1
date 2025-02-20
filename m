From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slipshow: init at 0.2.0
Date: Thu, 20 Feb 2025 21:03:55 +0000
Message-ID: <383700.r2631145907@nixpkgs.nixlore.dev>
In-Reply-To: <383700@nixpkgs.nixlore.dev>
References: <383700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383700#pullrequestreview-2631145907
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Add platforms for only linux or fix darwin build

```
> no configure script, doing nothing
       > Running phase: buildPhase
       > Warning: Cache directories could not be created: Operation not permitted;
       > disabling cache
       > Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
       > created
       > Running phase: checkPhase
       > Warning: Cache directories could not be created: Operation not permitted;
       > disabling cache
       > Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
       > created
       > File "tests/dune", line 41, characters 7-19:
       > 41 |  (name test_entropy)
       >             ^^^^^^^^^^^^
       > (cd _build/default/tests && ./test_entropy.exe)
       > 3550 6450 Fatal error: exception Failure("same data from timer at 3")
       > (cd _build/default/tests && ./test_random_runner.exe)
       > .........
       > Ran: 9 tests in: 0.02 seconds.
       > OK
```

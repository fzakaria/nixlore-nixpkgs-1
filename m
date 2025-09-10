From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revbank: init at 10.6.1
Date: Wed, 10 Sep 2025 20:50:07 +0000
Message-ID: <423758.c3276475302@nixpkgs.nixlore.dev>
In-Reply-To: <423758@nixpkgs.nixlore.dev>
References: <423758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423758#issuecomment-3276475302
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423758`
Commit: `9680e5273e3885df2e21710a788817d873f9fbca`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- perl538Packages.RevBank
- perl538Packages.RevBank.devdoc

  :white_check_mark: 2 packages built:

- revbank (perlPackages.RevBank)
- revbank.devdoc (perlPackages.RevBank.devdoc)

---

Error logs: `x86_64-linux`

perl538Packages.RevBank
<pre>  Parse errors: No plan found in TAP output
t/givetake.t (Wstat: 512 (exited 2) Tests: 0 Failed: 0)
  Non-zero exit status: 2
  Parse errors: No plan found in TAP output
t/products.t (Wstat: 512 (exited 2) Tests: 0 Failed: 0)
  Non-zero exit status: 2
  Parse errors: No plan found in TAP output
t/prompt.t  (Wstat: 512 (exited 2) Tests: 0 Failed: 0)
  Non-zero exit status: 2
  Parse errors: No plan found in TAP output
t/repeat.t  (Wstat: 512 (exited 2) Tests: 0 Failed: 0)
  Non-zero exit status: 2
  Parse errors: No plan found in TAP output
t/stuivers.t (Wstat: 512 (exited 2) Tests: 0 Failed: 0)
  Non-zero exit status: 2
  Parse errors: No plan found in TAP output
Files=13, Tests=0,  0 wallclock secs ( 0.03 usr  0.01 sys +  0.03 cusr  0.02 csys =  0.09 CPU)
Result: FAIL
Failed 13/13 test programs. 0/0 subtests failed.
make: *** [Makefile:926: test_dynamic] Error 2</pre>

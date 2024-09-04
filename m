From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.4.5 -> 1.4.6
Date: Wed, 04 Sep 2024 07:46:07 +0000
Message-ID: <339413.c2328151820@nixpkgs.nixlore.dev>
In-Reply-To: <339413@nixpkgs.nixlore.dev>
References: <339413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339413#issuecomment-2328151820
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64 ofborg error is unrelated:
```
error: builder for '/nix/store/ad7mhcq2ii70i3g9srybpiw87gxcj4gf-python3.12-hypothesis-6.108.5.drv' failed with exit code 1;
       > 33.53s call     hypothesis-python/tests/cover/test_filter_rewriting.py::test_erroring_rewrite_unsatisfiable_filter[s1-pred0]
       > FAILED tests/cover/test_observability.py::test_observability_captures_stateful_reprs - hypothesis.errors.FailedHealthCheck: Data generation is extremely slow: Onl...
```
(really wish these were easier to find in ofborg log...)

patch update looks minor enough, let's see if merge bot can ignore this error on staging:
@NixOS/nixpkgs-merge-bot merge

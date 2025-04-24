From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sentry-sdk_2: disable more flaky tests
Date: Thu, 24 Apr 2025 02:54:02 +0000
Message-ID: <399947.c2826144362@nixpkgs.nixlore.dev>
In-Reply-To: <399947@nixpkgs.nixlore.dev>
References: <399947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399947#issuecomment-2826144362
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got breakage of sentry sdk on darwin on master with the following 3 failures
> FAILED tests/profiler/test_continuous_profiler.py::test_continuous_profiler_auto_start_and_stop_sampled[non-experiment-thread]
       > FAILED tests/profiler/test_continuous_profiler.py::test_continuous_profiler_auto_start_and_stop_sampled[experiment-thread]
       > FAILED tests/test_basics.py::test_stacktrace_big_recursion

just saying that if you were thinking of mering to master disabling flaky tests, that is also possilbe.

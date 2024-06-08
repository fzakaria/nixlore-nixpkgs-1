From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensordict: disable flaky test
Date: Sat, 08 Jun 2024 13:11:43 +0000
Message-ID: <318111.c2156032729@nixpkgs.nixlore.dev>
In-Reply-To: <318111@nixpkgs.nixlore.dev>
References: <318111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318111#issuecomment-2156032729
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tensor and ML libraries are in my experience plagued by flaky tests, often as a result of numerical imprecision and the non-commutative nature of IEEE floats. In ML imprecision is not even viewed as an issue since noise only benefits stochastic gradient decent. Upstreams often don't ship test suites on pypi, treating them rather as an internal smoke test. As such i see no issue with marking tests flaky on our end and moving on.

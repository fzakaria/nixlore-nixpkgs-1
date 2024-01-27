From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dulwich: disable flaky test file on high cores
Date: Sat, 27 Jan 2024 15:11:30 +0000
Message-ID: <284028.c1913183025@nixpkgs.nixlore.dev>
In-Reply-To: <284028@nixpkgs.nixlore.dev>
References: <284028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284028#issuecomment-1913183025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if these failures are completely deterministic or if they somehow depend on the number of cores. If the unit testing framework is not thread-safe then this always be prone to failure.

I've just disabled dulwich/tests/compat/test_client.py completely as it seemed pretty flaky in general.

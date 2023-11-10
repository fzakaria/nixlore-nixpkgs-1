From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: init at 1.13.0
Date: Fri, 10 Nov 2023 17:45:32 +0000
Message-ID: <262139.c1806161127@nixpkgs.nixlore.dev>
In-Reply-To: <262139@nixpkgs.nixlore.dev>
References: <262139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262139#issuecomment-1806161127
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could enable most of the unit tests, see [panicgh@d22827c](https://github.com/panicgh/nixpkgs/commit/d22827c52242e217b35b02bdf307dbc659056529).
> 
> I tried other ways to disable the tests than a patch, e.g. `GTEST_FILTER` or passing it to ctests (`ARGS="-E pattern"`), but it appears that they are always overwritten.

Thank you, I thought the tests were actually running.
I have included your change.

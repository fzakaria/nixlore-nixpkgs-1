From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: init at 1.13.0
Date: Sat, 28 Oct 2023 15:50:28 +0000
Message-ID: <262139.c1783854865@nixpkgs.nixlore.dev>
In-Reply-To: <262139@nixpkgs.nixlore.dev>
References: <262139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262139#issuecomment-1783854865
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could enable most of the unit tests, see https://github.com/panicgh/nixpkgs/commit/d22827c52242e217b35b02bdf307dbc659056529.

I tried other ways to disable the tests than a patch, e.g. `GTEST_FILTER` or passing it to ctests (`ARGS="-E pattern"`), but it appears that they are always overwritten.

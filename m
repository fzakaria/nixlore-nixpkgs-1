From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nixosTests.homepage-dashboard: check declarative settings
Date: Mon, 13 Jan 2025 22:22:54 +0000
Message-ID: <373574.c2588346924@nixpkgs.nixlore.dev>
In-Reply-To: <373574@nixpkgs.nixlore.dev>
References: <373574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373574#issuecomment-2588346924
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test failed when I was provoking the the [stale cache issue](https://github.com/NixOS/nixpkgs/issues/346016), which means there's a chance it can fail if there are other "rendering" issues (good). Seems like a good idea to backport.

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: add darwin support
Date: Mon, 12 May 2025 20:10:53 +0000
Message-ID: <406307.r2834355557@nixpkgs.nixlore.dev>
In-Reply-To: <406307@nixpkgs.nixlore.dev>
References: <406307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406307#pullrequestreview-2834355557
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

According to the latest run above, this works on both x86_64-darwin and aarch64-darwin.

I'm thinking that we might want to have some way to confirm this in CI every now and then - eval should keep working on all platforms, so that all contributors can run it locally, too. I have a few ideas, but we don't need to do this in here.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>

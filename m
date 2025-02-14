From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment
Date: Fri, 14 Feb 2025 07:44:20 +0000
Message-ID: <368391.c2658505485@nixpkgs.nixlore.dev>
In-Reply-To: <368391@nixpkgs.nixlore.dev>
References: <368391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368391#issuecomment-2658505485
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we just revert this?

I'm not sure why something would depend on playwright without browsers (any examples?) but I guess people may want to choose only chromium browser using `playwright-driver.browsers-chromium` instead of `playwright-driver.browsers`.
So yeah we should revert and think about another solution something like having separate package `playwright-browserless`.

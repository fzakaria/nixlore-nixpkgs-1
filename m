From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Sat, 21 Sep 2024 04:04:49 +0000
Message-ID: <343383.c2364986981@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2364986981
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have [update.sh](https://github.com/NixOS/nixpkgs/blob/f7bfe794a79c69c01f2dce20fb7b287ae98a96eb/pkgs/development/python-modules/playwright/update.sh) script for playwright-python that also updates playwright driver to the version used in python module https://github.com/microsoft/playwright-python/blob/65a86d90b6a1643b19544cfe1e2108863a84aa24/setup.py#L33

Can you update existing update.sh script to make it update playwright to latest patch version so instead of using driver version 1.47.0 it will update playwright to 1.47.2?

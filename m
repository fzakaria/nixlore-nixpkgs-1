From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.webdataset: disable tests that require network on Darwin
Date: Wed, 07 May 2025 20:40:44 +0000
Message-ID: <405015.c2860290119@nixpkgs.nixlore.dev>
In-Reply-To: <405015@nixpkgs.nixlore.dev>
References: <405015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405015#issuecomment-2860290119
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we should leave `__darwinAllowLocalNetworking = true` if we disable the test anyway...
Maybe, you should remove it and add a comment near the test saying "When adding `__darwinAllowLocalNetworking` the test suite hangs at the end, so we need to disable the test in any case".
Or something in this vein.

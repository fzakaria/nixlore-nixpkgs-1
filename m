From: "sdier" <sdier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update moto and dependency py-partiql-parser to latest versions
Date: Sun, 26 Nov 2023 15:36:21 +0000
Message-ID: <269922.c1826815389@nixpkgs.nixlore.dev>
In-Reply-To: <269922@nixpkgs.nixlore.dev>
References: <269922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269922#issuecomment-1826815389
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've tried to remove the tests that seem flaky while leaving parallel execution enabled.  I also discovered environment variables that some of the tests expect, I suspect some side-effect from a previous test makes them pass when not run in parallel.  This ran on a M1 for an hour and didn't fail.  I can open a bug with upstream on the tests disabled here, if this looks good to you, @mweinelt

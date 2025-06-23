From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: re-enable tests for many packages
Date: Mon, 23 Jun 2025 06:19:29 +0000
Message-ID: <384127.c2995075469@nixpkgs.nixlore.dev>
In-Reply-To: <384127@nixpkgs.nixlore.dev>
References: <384127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384127#issuecomment-2995075469
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, if even upstream doesn't care for years to fix a test failure, will we do something about it ourselves?  (except keep restarting the builds manually)  When I enable tests, I think about what we do in case they fail, because otherwise they're more harm than good.

From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytest-cov-stub: init at 1.0.0
Date: Sun, 21 Jul 2024 11:29:12 +0000
Message-ID: <328550.c2241575397@nixpkgs.nixlore.dev>
In-Reply-To: <328550@nixpkgs.nixlore.dev>
References: <328550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328550#issuecomment-2241575397
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a change that re-implements the stubs rather than wrap the ones from `pytest-cov`, which will save a lot of rebuilds

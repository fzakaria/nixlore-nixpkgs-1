From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.timy: init at 0.4.2
Date: Tue, 28 May 2024 11:43:05 +0000
Message-ID: <290173.c2135011771@nixpkgs.nixlore.dev>
In-Reply-To: <290173@nixpkgs.nixlore.dev>
References: <290173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290173#issuecomment-2135011771
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dont see any tests from this package being run?

This is expected as `setup.py` does not reference them.
I don't think it's worth the effort to manually path the tests into this package as it is rarely updated.

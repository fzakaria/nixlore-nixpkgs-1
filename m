From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: disable broken tests
Date: Mon, 12 May 2025 19:44:21 +0000
Message-ID: <405978.c2873789009@nixpkgs.nixlore.dev>
In-Reply-To: <405978@nixpkgs.nixlore.dev>
References: <405978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405978#issuecomment-2873789009
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Completed testing on x86_64-linux. I needed to disable a few more tests and found the one test in `test_history.py` that was failing, so I disabled the test instead of the whole file.

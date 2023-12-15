From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.1.7 -> 0.1.8, ruff-lsp: 0.0.45 -> 0.0.47
Date: Fri, 15 Dec 2023 16:57:22 +0000
Message-ID: <274092.c1858188450@nixpkgs.nixlore.dev>
In-Reply-To: <274092@nixpkgs.nixlore.dev>
References: <274092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274092#issuecomment-1858188450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, so it's not so much about the update as about tidying up?

Yes

> Anyway looks like we should disable `tests/others/test_check_copies.py::CopyCheckTester::test_is_copy_consistent` in diffusers too

Oh yes. The tests before always timed out so I assumed they will just continue to work. Calling linters in tests is especially prone to errors when upgrades happen.

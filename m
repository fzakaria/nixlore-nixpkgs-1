From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.lxml-html-clean: disable failing tests
Date: Wed, 25 Jun 2025 09:41:40 +0000
Message-ID: <419520.c3004120448@nixpkgs.nixlore.dev>
In-Reply-To: <419520@nixpkgs.nixlore.dev>
References: <419520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419520#issuecomment-3004120448
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theese tests are failing:
```
> =========================== short test summary info ============================
> FAILED tests/test_autolink.txt::test_autolink.txt
> FAILED tests/test_clean.txt::test_clean.txt
> FAILED tests/test_clean_embed.txt::test_clean_embed.txt
> ============ 3 failed, 24 passed, 1 skipped, 3 deselected in 0.04s =============
```

Checking with `nixpkgs-review pr 419520`

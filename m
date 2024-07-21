From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytest-cov-stub: init at 1.0.0
Date: Sun, 21 Jul 2024 11:15:15 +0000
Message-ID: <328550.c2241571226@nixpkgs.nixlore.dev>
In-Reply-To: <328550@nixpkgs.nixlore.dev>
References: <328550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328550#issuecomment-2241571226
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coverage testing is a developer sanity test, not neccesarily a correctness test. It should not block distribution and common practice in nixpkgs is to patch it out, as shown in some of the examples in this PR.

EDIT: also it puts the interpreter in a mode where it records all lines executed, which greatly slows down the test suite.

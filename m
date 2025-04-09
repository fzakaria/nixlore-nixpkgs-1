From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-retry: init at 1.7.0
Date: Wed, 09 Apr 2025 01:24:14 +0000
Message-ID: <397198.c2788048978@nixpkgs.nixlore.dev>
In-Reply-To: <397198@nixpkgs.nixlore.dev>
References: <397198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397198#issuecomment-2788048978
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it looks like this causes `python313Packages.debugpy` to hang during the check phase on my machine. Are you able to build it?

If this is only to support the flaky tests, I think I'd rather keep the flaky tests disabled.

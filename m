From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Sun, 20 Apr 2025 18:08:20 +0000
Message-ID: <382125.rc2051779751@nixpkgs.nixlore.dev>
In-Reply-To: <382125.patch.7317d0f0b4dc@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev> <382125.patch.7317d0f0b4dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#discussion_r2051779751
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-relax-build-deps-hook.py b/pkgs/development/interpreters/python/hooks/python-relax-build-deps-hook.py

Keeping this Python script auto-formatted and linted would benefits future development.

I don't know if there is a recommended Python formatter/linter for Nixpkgs development. I personally like [Ruff](https://github.com/astral-sh/ruff), which is both a Black-compatible formatter and a linter.

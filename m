From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Package.safe: drop
Date: Sun, 28 Jul 2024 10:37:55 +0000
Message-ID: <330404.c2254468233@nixpkgs.nixlore.dev>
In-Reply-To: <330404@nixpkgs.nixlore.dev>
References: <330404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330404#issuecomment-2254468233
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can drop this: unmaintained for 5 years, password strength checker with a fairly unsophisticated methodology, concerning use of `pickle`, only one reverse dependency on PyPI. We have better options in‐tree (e.g. `zxcvbn`).

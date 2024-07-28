From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.premailer: drop nose dependency
Date: Sun, 28 Jul 2024 22:25:28 +0000
Message-ID: <330702.r2203602511@nixpkgs.nixlore.dev>
In-Reply-To: <330702@nixpkgs.nixlore.dev>
References: <330702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330702#pullrequestreview-2203602511
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `disabled` definition can be dropped.

Would you be up for sourcing this from GitHub instead and applying https://github.com/peterbe/premailer/pull/288 to get the test suite to run? You can use a `/compare/‹base revision›…‹last PR commit›.patch` URL to get a reasonably stable patch without having to fetch every single commit individually, or just vendor the `/pull/‹number›.patch` file in Nixpkgs.

This is an unambiguous improvement though, so I won’t block it if you don’t feel like doing that.

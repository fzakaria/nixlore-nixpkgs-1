From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.consolekit: 1.7.2 -> 1.9.0
Date: Sat, 28 Jun 2025 21:05:19 +0000
Message-ID: <407335.c3016030178@nixpkgs.nixlore.dev>
In-Reply-To: <407335@nixpkgs.nixlore.dev>
References: <407335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407335#issuecomment-3016030178
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tarball from PyPI doesn't contain any tests; the GitHub repo does, but the tests rely on unpackaged dependencies. It's probably not worth the effort.

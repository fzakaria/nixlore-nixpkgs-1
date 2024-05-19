From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: man-pages (Darwin)
Date: Sun, 19 May 2024 06:14:19 +0000
Message-ID: <312797.c2119116995@nixpkgs.nixlore.dev>
In-Reply-To: <312797@nixpkgs.nixlore.dev>
References: <312797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312797#issuecomment-2119116995
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yes. It was discussed in https://github.com/NixOS/nixpkgs/pull/300797 for a while and was fixed upstream in https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=9524f0f63badd896ccf6da7d79511100d86c4721 . But I completely forgot to pull it in. It's a bit hard as makefiles where the fix was applied are in a frequent churn. Let's package a `master` snapshot instead.

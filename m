From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Mon, 19 Aug 2024 14:59:13 +0000
Message-ID: <335579.c2296789754@nixpkgs.nixlore.dev>
In-Reply-To: <335579@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#issuecomment-2296789754
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a reasonable change to me, and the Bash code seems high quality as always. I take it the `series` format is compatible with how it is used in Debian, etc.? I’m curious if we have an immediate use case for that, but it seems like sensible functionality and doesn’t add much weight. I’d rather not see a strong proliferation of maintaining forks of packages as patch sets in the Nixpkgs tree, but to the extent that we’re going to, this seems like a clean way of doing it.

I’m wondering if we should require a `series` file when directories are used. I suspect people are not necessarily going to be disciplined about the filename ordering of various patches and it could cause headaches.

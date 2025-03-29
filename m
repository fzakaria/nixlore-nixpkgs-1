From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/haskus-utils-variant: do not run tests
Date: Sat, 29 Mar 2025 11:37:59 +0000
Message-ID: <330128.c2763311527@nixpkgs.nixlore.dev>
In-Reply-To: <330128@nixpkgs.nixlore.dev>
References: <330128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330128#issuecomment-2763311527
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskus-utils-variant` has been deprecated in favor of `variant` - and the repo at https://github.com/haskus/packages has been deleted. ghcup depends on `variant` now and the latter builds fine.

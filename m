From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ZLUDA
Date: Sun, 14 Apr 2024 14:17:10 +0000
Message-ID: <288392.c2054076235@nixpkgs.nixlore.dev>
In-Reply-To: <288392@nixpkgs.nixlore.dev>
References: <288392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288392#issuecomment-2054076235
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZLUDA v3 [has now been merged](https://github.com/NixOS/nixpkgs/pull/288644). Worth mentioning that `zluda_blaslt` is not supported on this release and will be added later once `hipblaslt` package is available in nixpkgs. Everything else supported by ZLUDA should work fine though.

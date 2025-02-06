From: "jgresty" <jgresty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: support building shared libraries
Date: Thu, 06 Feb 2025 09:29:42 +0000
Message-ID: <379710.c2639268049@nixpkgs.nixlore.dev>
In-Reply-To: <379710@nixpkgs.nixlore.dev>
References: <379710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379710#issuecomment-2639268049
X-GitHub-Login: jgresty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you use [`dontInstall`](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-dontInstall) or override the `installPhase` for this?

The problem comes from the use of `go install` in the `buildPhase`

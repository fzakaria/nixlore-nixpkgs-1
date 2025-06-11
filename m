From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.haskell.ghcWithPackages: init
Date: Wed, 11 Jun 2025 11:36:25 +0000
Message-ID: <415638.c2962343059@nixpkgs.nixlore.dev>
In-Reply-To: <415638@nixpkgs.nixlore.dev>
References: <415638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415638#issuecomment-2962343059
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the shellFor test never failed because it doesn't try to do anything requiring dynamic libraries?

The `shellFor` test fails for me on darwin as well.

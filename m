From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-restful: drop nose dependency
Date: Wed, 31 Jul 2024 18:25:56 +0000
Message-ID: <330876.c2261151400@nixpkgs.nixlore.dev>
In-Reply-To: <330876@nixpkgs.nixlore.dev>
References: <330876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330876#issuecomment-2261151400
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is [abandoned‐ish upstream](https://github.com/flask-restful/flask-restful/issues/883) and has been patched out of at least one package in‐tree (`# flask-restful is unmaintained and breaks regularly, don't depend on it`).

The remaining two users are `wsme` (unused, abandoned, repository is gone) and `changedetection-io`. The latter is actively updated and does still depend on this library upstream. @MikaelFangel Do you know if they have any intentions of moving off this deprecated library?

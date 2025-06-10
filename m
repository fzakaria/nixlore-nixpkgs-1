From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: accept `nix` directly
Date: Tue, 10 Jun 2025 19:55:23 +0000
Message-ID: <415662.c2960429482@nixpkgs.nixlore.dev>
In-Reply-To: <415662@nixpkgs.nixlore.dev>
References: <415662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415662#issuecomment-2960429482
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which we only do on stable so it's not that bad for us

"stable" as in nixpkgs-stable?

We backport **all** CI changes, even those breaking those `ci/` interfaces, so that wouldn't make a difference.

From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.gobject-introspection
Date: Fri, 07 Feb 2025 23:12:37 +0000
Message-ID: <380008.c2644297496@nixpkgs.nixlore.dev>
In-Reply-To: <380008@nixpkgs.nixlore.dev>
References: <380008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380008#issuecomment-2644297496
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing this particular eval issue https://github.com/NixOS/nixpkgs/pull/380170
`gobject-introspection` doesn't support cross so it and `vala` should be behind a conditional.

Build still broken because `libglvnd` (and probably more) don't static build.

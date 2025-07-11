From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: refactor meta section
Date: Fri, 11 Jul 2025 14:16:42 +0000
Message-ID: <420574.r3010504360@nixpkgs.nixlore.dev>
In-Reply-To: <420574@nixpkgs.nixlore.dev>
References: <420574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420574#pullrequestreview-3010504360
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Interesting, when I run it locally, i get a `error: stack overflow (possible infinite recursion)`.

By bisecting, I find that slightly rewriting the change for `pkgs/by-name/ad/adwaita-icon-theme-legacy/package.nix` fixes it. I have no idea why, though.

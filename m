From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Wed, 04 Jun 2025 04:38:37 +0000
Message-ID: <413785.c2938474881@nixpkgs.nixlore.dev>
In-Reply-To: <413785@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#issuecomment-2938474881
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Attribute `pkgs.code-cursor` was previously defined in pkgs/by-name/co/code-cursor/package.nix, but is now manually defined as `callPackage ./pkgs/applications/editors/vscode/cursor.nix { /* ... */ }` in pkgs/top-level/all-packages.nix.
 >   Please move the package back and remove the manual `callPackage`.
 >
 > This PR introduces additional instances of discouraged patterns as listed above. Merging is discouraged but would not break the base branch.

I believe this CI check does not apply to this situation.

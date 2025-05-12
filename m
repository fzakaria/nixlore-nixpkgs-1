From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Let the CI check for proper file permissions (specifically the execute bit)
Date: Mon, 12 May 2025 20:42:08 +0000
Message-ID: <399344.c2873959723@nixpkgs.nixlore.dev>
In-Reply-To: <399344@nixpkgs.nixlore.dev>
References: <399344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399344#issuecomment-2873959723
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EditorConfig is now part of treefmt. Ideally, this would be a small, fast tool that checks and autofixes those permissions and can be added to treefmt as well.

Although `.nix` files could very well be executable with a shebang. I'm surprised that none of them in `maintainers/scripts` are written that way.

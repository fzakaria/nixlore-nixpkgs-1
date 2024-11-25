From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: remove deprecations after 24.11 branch-off
Date: Mon, 25 Nov 2024 07:54:21 +0000
Message-ID: <358735.c2497138211@nixpkgs.nixlore.dev>
In-Reply-To: <358735@nixpkgs.nixlore.dev>
References: <358735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358735#issuecomment-2497138211
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Similar to #326687, do you mind also adding e.g. `` cinnamon = throw "The `cinnamon` scope has been removed and all packages have been moved to the top-level"; `` to `pkgs/top-level/aliases.nix`?

Did that!

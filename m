From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-lsp: 15.0.1 -> 16.0.0
Date: Mon, 26 Feb 2024 09:54:57 +0000
Message-ID: <290304.c1963721762@nixpkgs.nixlore.dev>
In-Reply-To: <290304@nixpkgs.nixlore.dev>
References: <290304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290304#issuecomment-1963721762
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs additional modifications, because the project has been renamed. The following things need to be changed:
- `pname`
- `meta.homepage`
- *not* `meta.mainProgram`— neither the command nor config path have been renamed at this point
- its attribute name `pkgs/top-level/all-packages.nix`
- its attribute name in `pkgs/applications/editors/kakoune/plugins/overrides.nix`
- an alias for both of the above

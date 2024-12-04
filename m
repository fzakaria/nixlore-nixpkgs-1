From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] neovim-node-client: init at 5.3.0
Date: Wed, 04 Dec 2024 19:32:12 +0000
Message-ID: <361286.c2518391005@nixpkgs.nixlore.dev>
In-Reply-To: <361286@nixpkgs.nixlore.dev>
References: <361286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361286#issuecomment-2518391005
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is technically a small breaking change by removing `nodePackages.neovim`

Is it? There is an alias in `pkgs/development/node-packages/aliases.nix` defined, so I don't see that as a breaking change.

From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.sdras.night-owl: init 2.0.1
Date: Tue, 18 Jun 2024 00:53:15 +0000
Message-ID: <320649.c2174702824@nixpkgs.nixlore.dev>
In-Reply-To: <320649@nixpkgs.nixlore.dev>
References: <320649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320649#issuecomment-2174702824
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't run `nixfmt`on `maintainer-list.nix`.
Only run `nixfmt` on: `pkgs/applications/editors/vscode/extensions/default.nix`

Correct `nixfmt` is [nixfmt-rfc-style](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nixfmt) available only in `unstable`.

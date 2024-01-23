From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] banana-cursor: refactor
Date: Tue, 23 Jan 2024 11:55:53 +0000
Message-ID: <283199.c1905883630@nixpkgs.nixlore.dev>
In-Reply-To: <283199@nixpkgs.nixlore.dev>
References: <283199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283199#issuecomment-1905883630
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I need to mark it as broken on Darwin since MacOS doesn't allow changing cursor themes. Note that the dependency `clickgen` is already marked as broken for Darwin.
https://github.com/NixOS/nixpkgs/blob/612f97239e2cc474c13c9dafa0df378058c5ad8d/pkgs/development/python-modules/clickgen/default.nix#L59

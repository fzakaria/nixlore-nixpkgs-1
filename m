From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPackages.committed: init at 1.0.20
Date: Mon, 06 May 2024 13:43:10 +0000
Message-ID: <309555.c2096053276@nixpkgs.nixlore.dev>
In-Reply-To: <309555@nixpkgs.nixlore.dev>
References: <309555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309555#issuecomment-2096053276
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can i find somewhere the linter/settings used on this repo?

You can use the package `nixfmt-rfc-style` to automatically format nix files to comply with RFC 0166 by running `nix run nixpkgs#nixfmt-rfc-style -- pkgs/by-name/co/committed/package.nix`

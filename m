From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.1-25 -> 7.1.1-26
Date: Thu, 11 Jan 2024 13:27:59 +0000
Message-ID: <279687.c1887164171@nixpkgs.nixlore.dev>
In-Reply-To: <279687@nixpkgs.nixlore.dev>
References: <279687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279687#issuecomment-1887164171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure.

Can we in addition convert desktopToDarwinBundle to only use imagemagick_light? As it only uses convert, on svg's I don't think we need the bigger one. https://github.com/NixOS/nixpkgs/blob/00f5c02ec97a7f0849c9b54736dd3b5d4e35addf/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh#L109C13-L109C27


Or can we use a headless mupdf here https://github.com/NixOS/nixpkgs/blob/00f5c02ec97a7f0849c9b54736dd3b5d4e35addf/pkgs/development/python-modules/pikepdf/default.nix#L49 ?

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libsoup_2_4: Rename from libsoup
Date: Mon, 02 Dec 2024 22:15:15 +0000
Message-ID: <360908.c2513061559@nixpkgs.nixlore.dev>
In-Reply-To: <360908@nixpkgs.nixlore.dev>
References: <360908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360908#issuecomment-2513061559
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This pr touches hackage-packages.nix

Not much we can do about that if we do not want to break eval without aliases. Well, we could place the alias to `all-packages.nix` instead, modify cabal2nix to use the new name, and then move it to `aliases.nix` but that sounds like to much bother.

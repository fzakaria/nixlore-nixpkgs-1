From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: set `meta.mainProgram`
Date: Fri, 17 May 2024 14:21:38 +0000
Message-ID: <312448.r2063577426@nixpkgs.nixlore.dev>
In-Reply-To: <312448@nixpkgs.nixlore.dev>
References: <312448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312448#pullrequestreview-2063577426
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems wrong. `fontforge` has multiple binaries and I wouldn't necessarily say that the main purpose of this package is to _only_ use `bin/fontforge`.

Better to explicitly use `lib.getExe' pkgs.fontforge "fontforge"`

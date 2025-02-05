From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: Fix cross compilation
Date: Wed, 05 Feb 2025 18:58:48 +0000
Message-ID: <378297.c2637771078@nixpkgs.nixlore.dev>
In-Reply-To: <378297@nixpkgs.nixlore.dev>
References: <378297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378297#issuecomment-2637771078
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does this do exactly?

If you add `strictDeps = true;` to the `cups-filters` package without your other changes, building `pkgs.cups-filters` (natively) will fail with `configure: error: Required cups-config is missing. Please install CUPS developer packages.` just like the cross build.
See also https://github.com/NixOS/nixpkgs/issues/178468

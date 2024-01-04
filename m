From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive broken fira font in lualatex (with fontsetup)
Date: Thu, 04 Jan 2024 17:57:29 +0000
Message-ID: <278718.c1877530452@nixpkgs.nixlore.dev>
In-Reply-To: <278718@nixpkgs.nixlore.dev>
References: <278718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278718#issuecomment-1877530452
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if there is a mechanism that could ensure that this cache is not mismatched with the nix store (which I doubt)

This sounds like a duplicate of #180639: can/should we generate a system font cache for Lua directly within the TeX Live environment? Would that solve the issue at hand? I have no idea! And one should weight the benefits against the build time costs which may (or may not) be significant.

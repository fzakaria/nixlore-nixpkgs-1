From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keepassxc on Darwin (`error: use of undeclared identifier 'NSAppearanceNameDarkAqua'`)
Date: Mon, 23 Oct 2023 18:34:13 +0000
Message-ID: <262795.c1775785468@nixpkgs.nixlore.dev>
In-Reply-To: <262795@nixpkgs.nixlore.dev>
References: <262795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262795#issuecomment-1775785468
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank , you're absolutely right about `wrapGAppsHook` being the problem. How did you find that out?

Removing it temporarily does indeed seem to let the build complete. What would be the purpose of keeping `wrapGAppsHook` on macOS and not add it as a `linux`-only dependency?

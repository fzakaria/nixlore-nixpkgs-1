From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rio-stac: init at 0.10.1
Date: Tue, 25 Mar 2025 17:25:02 +0000
Message-ID: <392056.c2752012965@nixpkgs.nixlore.dev>
In-Reply-To: <392056@nixpkgs.nixlore.dev>
References: <392056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392056#issuecomment-2752012965
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It is indeed a CLI, so you should add `meta.mainProgram` and `versionCheckHook` if possible.
> > Also, add a `pkgs/by-name/ri/rio-stac/package.nix` containing:
> > ```nix
> > { python3Packages }: with python3Packages; toPythonApplication rio-stac
> > ```
> 
> Thanks @GaetanLepage !
> 
> But the when I built this locally, I found no `bin` folder being generated. So I'm actually not sure what is the issue. So I didn't add it. [earlier comment](https://github.com/NixOS/nixpkgs/pull/392056#discussion_r2008995563)

Maybe it's a packaging issue on their end then... It's fine to package only the library for now. But it would be better to at least open an issue upstream.

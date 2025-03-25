From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rio-stac: init at 0.10.1
Date: Tue, 25 Mar 2025 16:56:29 +0000
Message-ID: <392056.c2751934248@nixpkgs.nixlore.dev>
In-Reply-To: <392056@nixpkgs.nixlore.dev>
References: <392056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392056#issuecomment-2751934248
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is indeed a CLI, so you should add `meta.mainProgram` and `versionCheckHook` if possible.
> 
> Also, add a `pkgs/by-name/ri/rio-stac/package.nix` containing:
> 
> ```nix
> { python3Packages }: with python3Packages; toPythonApplication rio-stac
> ```

Thanks @GaetanLepage !

But the when I built this locally, I found no `bin` folder being generated. So I'm actually not sure what is the issue. So I didn't add it. [earlier comment](https://github.com/NixOS/nixpkgs/pull/392056#discussion_r2008995563)

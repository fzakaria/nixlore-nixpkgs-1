From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rio-stac: init at 0.10.1
Date: Tue, 25 Mar 2025 16:27:34 +0000
Message-ID: <392056.c2751842467@nixpkgs.nixlore.dev>
In-Reply-To: <392056@nixpkgs.nixlore.dev>
References: <392056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392056#issuecomment-2751842467
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is indeed a CLI, so you should add `meta.mainProgram` and `versionCheckHook` if possible.

Also, add a `pkgs/by-name/ri/rio-stac/package.nix` containing:
```nix
{ python3Packages }: with python3Packages; toPythonApplication rio-stac
```

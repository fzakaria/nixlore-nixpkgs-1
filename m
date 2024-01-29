From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btor2tools: fix build with gcc 13
Date: Mon, 29 Jan 2024 20:31:54 +0000
Message-ID: <284834.c1915512871@nixpkgs.nixlore.dev>
In-Reply-To: <284834@nixpkgs.nixlore.dev>
References: <284834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284834#issuecomment-1915512871
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll probably do the migration to by-name later, but the error message seems to be wrong? @infinisil 

```
pkgs.btor2tools: This top-level package was previously defined in pkgs/by-name/bt/btor2tools/package.nix, but is now manually defined as `callPackage ./pkgs/applications/science/logic/btor2tools { }` (e.g. in `pkgs/top-level/all-packages.nix`). Please move the package back and remove the manual `callPackage`.
Validation failed, see above errors
To run locally: ./maintainers/scripts/check-by-name.sh master https://github.com/NixOS/nixpkgs.git
Error: Process completed with exit code 1.
```

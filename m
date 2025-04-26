From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ghostscript: init at 0.7
Date: Sat, 26 Apr 2025 18:43:55 +0000
Message-ID: <401502.c2832518971@nixpkgs.nixlore.dev>
In-Reply-To: <401502@nixpkgs.nixlore.dev>
References: <401502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401502#issuecomment-2832518971
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following @mweinelt 's recommendation on Matrix, we plan to update all `callPackage` calls of the packages consuming `ghostscript` to ensure they are using `pkgs.ghostcript`:
```nix
foo = callPackage ../development/python-modules/foo { inherit (pkgs) ghostscript; };
```

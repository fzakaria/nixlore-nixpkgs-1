From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymc: 5.21.0 -> 5.21.1
Date: Fri, 07 Mar 2025 14:42:37 +0000
Message-ID: <387831.c2706621878@nixpkgs.nixlore.dev>
In-Reply-To: <387831@nixpkgs.nixlore.dev>
References: <387831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387831#issuecomment-2706621878
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's with the failing CI?

```
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.

Cannot nix-instantiate `python312Packages.pymc.passthru.tests` because:
error: attribute 'tests' in selection path 'python312Packages.pymc.passthru.tests' not found
```

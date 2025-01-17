From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] signal-desktop: 7.37.0 -> 7.38.0; signal-desktop(darwin): 7.37.0 -> 7.38.0
Date: Fri, 17 Jan 2025 20:44:54 +0000
Message-ID: <374389.c2599159236@nixpkgs.nixlore.dev>
In-Reply-To: <374389@nixpkgs.nixlore.dev>
References: <374389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374389#issuecomment-2599159236
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hash mismatch for darwin:

```
error: build of '/nix/store/v9swgkv9i51svl7blf2hgaxxi5kcqn26-signal-desktop-mac-universal-7.38.0.dmg.drv' on 'ssh://nix-darwin' failed: hash mismatch in fixed-output derivation '/nix/store/v9swgkv9i51svl7blf2hgaxxi5kcqn26-signal-desktop-mac-universal-7.38.0.dmg.drv':
         specified: sha256-C5wzKhJcH2FJQJk5u2FGBrGDbezHBIIIUMkkVV6T8S4=
            got:    sha256-bSpiK8Q5A0q4fUuVmLBaEjlVB7fXOcSHo5epelgHPA0=
```

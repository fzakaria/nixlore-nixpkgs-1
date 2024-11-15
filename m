From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine-discord-ipc-bridge: unstable-2023-08-09 -> 0.0.3
Date: Fri, 15 Nov 2024 20:29:15 +0000
Message-ID: <353900.c2479864957@nixpkgs.nixlore.dev>
In-Reply-To: <353900@nixpkgs.nixlore.dev>
References: <353900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353900#issuecomment-2479864957
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this suppose to build on x86_64 Linux platforms? When I try to install it onto my NixOS install (AMD CPU desktop), I get this error
```
       error: Package ‘wine-discord-ipc-bridge-0.0.3’ in /nix/store/aj5384f4ax3fg64zkxrw0b7daka0dxfr-source/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix:31 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "i686-windows"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```

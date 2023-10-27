From: "adingbatponder" <adingbatponder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden: 2023.9.0 -> 2023.9.3
Date: Fri, 27 Oct 2023 15:35:47 +0000
Message-ID: <262797.c1783121471@nixpkgs.nixlore.dev>
In-Reply-To: <262797@nixpkgs.nixlore.dev>
References: <262797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262797#issuecomment-1783121471
X-GitHub-Login: adingbatponder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to install bitwarden 
Get this:
building the system configuration...
error: Package ‘electron-24.8.6’ in /nix/var/nix/profiles/per-user/root/channels/nixos/pkgs/development/tools/electron/binary/generic.nix:27 is marked as insecure, refusing to evaluate.


       Known issues:
        - Electron version 24.8.6 is EOL

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) for `nixos-rebuild` you can add ‘electron-24.8.6’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "electron-24.8.6"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘electron-24.8.6’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "electron-24.8.6"
              ];
            }
(use '--show-trace' to show detailed location information)

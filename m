From: "ThwyIgo" <ThwyIgo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.plugins.addPlugins fail with error: Jetbrains IDEs with build 241.17890.1 are not in nixpkgs. Try update_plugins.py with --with-build
Date: Fri, 28 Mar 2025 17:52:41 +0000
Message-ID: <366062.c2762051881@nixpkgs.nixlore.dev>
In-Reply-To: <366062@nixpkgs.nixlore.dev>
References: <366062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366062#issuecomment-2762051881
X-GitHub-Login: ThwyIgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@theCapypara 
It works for idea-community, but with idea-ultimate the problem still exists. (`(pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-ultimate ["github-copilot"])`).
I'm using the 24.11 channel.
BUILD_ID="24.11.716288.d02d88f8de5b"

```
building Nix...
building the system configuration...
error:
       … while calling the 'head' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35741:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:33591:
       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.home-manager-thiago.serviceConfig':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/home-manager/nixos':

       … while evaluating the option `home-manager.users.thiago.home.activation.installPackages.data':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/home-manager/modules/home-environment.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Jetbrains IDEs with build 243.25659.59 are not in nixpkgs. Try update_plugins.py with --with-build?
```

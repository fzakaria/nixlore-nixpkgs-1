From: "jeantil" <jeantil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Wed, 18 Mar 2026 08:37:52 +0000
Message-ID: <332296.c4080693344@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-4080693344
X-GitHub-Login: jeantil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As previously reported this MR does install OTBR, after trying again and updating the package to target 2025-06-12, 
I have managed to replicate the full experience including the phone based provisioning that was eluding me in https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-3495599169

my config 
 - [version override](https://codeberg.org/jeantil/nixos-config/src/branch/main/flake.nix#L73)
 - [service declaration](https://codeberg.org/jeantil/nixos-config/src/branch/main/systems/eidos/services/home-assistant.nix#L74)

From: "Schuasda" <Schuasda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/hyprland:_bump_of_nixpkgs_causes_`error:_=E2=80=98mkI?= =?utf-8?q?f=E2=80=99_called_with_a_non-Boolean_condition`?=
Date: Thu, 24 Apr 2025 14:23:50 +0000
Message-ID: <400287.c2827843490@nixpkgs.nixlore.dev>
In-Reply-To: <400287@nixpkgs.nixlore.dev>
References: <400287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400287#issuecomment-2827843490
X-GitHub-Login: Schuasda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@malikwirin 

    … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/programs/wayland/hyprland.nix':

       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:35898:
       … while calling 'dischargeProperties'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38713:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38912:
       … while calling 'dischargeProperties'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38713:
       … while calling the 'throw' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38972:
       error: ‘mkIf’ called with a non-Boolean condition

i am using the standard 24.11 channel, so @h7x4 explanation makes sense to me. I will just wait, but it kinda sucks, that this prevents me from changing my config in any other way as well...

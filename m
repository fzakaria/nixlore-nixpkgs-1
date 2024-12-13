From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: all games say they are using 100+% cpu at all times(btop)
Date: Fri, 13 Dec 2024 06:40:25 +0000
Message-ID: <364814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364814
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All games that I open in Steam show +100%CPU usage on BTOP but none of my cores are being pushed on the main CPU display. This does not happen when the same games are open elsewhere like Heroic. I'm not sure if this is actually causing detrimental effects, but it is not expected behavior.

![image](https://github.com/user-attachments/assets/81405132-4f28-4090-93c0-f6a62079850f)

Open BTOP, and launch a game with Steam and click the application to see its details. It will always say it's at 100+% sometimes showing 4-500% usage.
 
I'm not sure exactly what is wrong, I tried looking at the logs and don't see anything that I would think does this, but I'm willing to poke around with some help to find the source of this issue as I don't want my hardware possibly being negatively affected. 

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0-rt7, NixOS, 25.05 (Warbler), 25.05.git.a73246e2eM`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, musnix, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

@K900

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364814

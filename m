From: "wiggleforlife" <wiggleforlife@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouth breaks terminal/X11 with nvidia on NixOS 23.11
Date: Sun, 28 Jan 2024 10:45:20 +0000
Message-ID: <274491.c1913551676@nixpkgs.nixlore.dev>
In-Reply-To: <274491@nixpkgs.nixlore.dev>
References: <274491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274491#issuecomment-1913551676
X-GitHub-Login: wiggleforlife
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with ThinkPad P1G4 + RTX 3070 Mobile. Seems to go away if I remove the `splash` kernel param (which Plymouth forces on). Only happens when I enable NVIDIA's fine-grained power management - I assume it's using iGPU otherwise?
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.73, NixOS, 23.11 (Tapir), 23.11.3019.8bf65f17d807`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

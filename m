From: "lagerstrom" <lagerstrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: AMD GPU fails after firmware update
Date: Thu, 19 Jun 2025 18:49:41 +0000
Message-ID: <418212.c2988895572@nixpkgs.nixlore.dev>
In-Reply-To: <418212@nixpkgs.nixlore.dev>
References: <418212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418212#issuecomment-2988895572
X-GitHub-Login: lagerstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the exact same issue and "solved" it by having the same overlay applied. 

### Additional context

#### Hardware info
```
Kernel: Linux 6.12.33
Display (LS49AG952NNXZA): 3840x1080 @ 60 Hz
CPU: AMD Ryzen 7 9800X3D
GPU: Integrated Radeon graphics [Integrated]
```

#### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.20250617.36ab78d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/rzpdp2vaaxaddl6gcg4wfyczvcg0yc7f-source`
```

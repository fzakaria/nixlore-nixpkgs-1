From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gwenview does not open AVIF or JXL anymore
Date: Fri, 15 Nov 2024 09:12:25 +0000
Message-ID: <351863.c2478303361@nixpkgs.nixlore.dev>
In-Reply-To: <351863@nixpkgs.nixlore.dev>
References: <351863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351863#issuecomment-2478303361
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that opening/saving AVIF/JXL in Gwenview and other programs like Spectacle is now fixed!

edit for system info:
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11.20241111.dc460ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/4r8s42c9mwfvgdlxv0izb1cmlzrsb5nz-source`
```

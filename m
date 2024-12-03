From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd-fonts broken in gnome after the split
Date: Tue, 03 Dec 2024 01:03:13 +0000
Message-ID: <361264.c2513314034@nixpkgs.nixlore.dev>
In-Reply-To: <361264@nixpkgs.nixlore.dev>
References: <361264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361264#issuecomment-2513314034
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you install the fonts? I'm not using GNOME, but for Noto* Nerd Font installed [via Nix profile and Fontconfig](https://wiki.nixos.org/wiki/Fonts#Let_Fontconfig_know_the_fonts_within_your_Nix_profile) on KDE Plasma 6, GNOME Fonts seemed to show nothing wrong:
![Screenshot_20241203_085205](https://github.com/user-attachments/assets/685b2fa1-1eec-4fe7-8b2c-a097fee0403a)
![Screenshot_20241203_085141](https://github.com/user-attachments/assets/38cc7922-6c6b-42c1-993b-925014c9f792)

## Metadata

```fish
~ 
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241128.c71ad5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/bm4ga8rzxqcydd16i39admpjwc01x94a-source`
```

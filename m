From: "DragonDev1906" <DragonDev1906@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: discord tab crashes, but not in firefox-bin
Date: Mon, 04 Nov 2024 18:54:10 +0000
Message-ID: <332540.c2455467587@nixpkgs.nixlore.dev>
In-Reply-To: <332540@nixpkgs.nixlore.dev>
References: <332540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332540#issuecomment-2455467587
X-GitHub-Login: DragonDev1906
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered the same issue with librewolf (131.0.3) on unstable:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11pre698755.807e9154dcb1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

**Edit:**
Some additional information in case it helps: Reverting to version 6.6.54 (boot menu) resolves this issue for me. I do not know if this is due to the kernel or other packages (mainly librewolf being on an older version that doesn't have this bug).

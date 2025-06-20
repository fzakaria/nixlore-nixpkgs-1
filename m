From: "mohshami" <mohshami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: AMD GPU fails after firmware update
Date: Fri, 20 Jun 2025 01:37:37 +0000
Message-ID: <418212.c2989564583@nixpkgs.nixlore.dev>
In-Reply-To: <418212@nixpkgs.nixlore.dev>
References: <418212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418212#issuecomment-2989564583
X-GitHub-Login: mohshami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have the same issue and the overlay workaround worked for me

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.05 (Warbler), 25.05.20250618.9ba04bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/nj4pscwrcbmm7ib6zwpgsv47rnd9jrq2-source`
```

I'm using a Minisforum BD790I X3D

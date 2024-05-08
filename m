From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma6 lock-screen: virtual keyboard not working
Date: Wed, 08 May 2024 09:31:05 +0000
Message-ID: <303526.c2100162808@nixpkgs.nixlore.dev>
In-Reply-To: <303526@nixpkgs.nixlore.dev>
References: <303526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303526#issuecomment-2100162808
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue for me with Plasma 6.0.4 (Wayland), KDE Framework 6.1.0.

- DE: Plasma 6.0.4 (Wayland) 
- WM: kwin 
- CPU: Intel i5-8250U (8) @ 3.400GHz 
- GPU: Intel UHD Graphics 620 

`nix-shell -p nix-info --run "nix-info -m"`:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.29, NixOS, 24.05 (Uakari), 24.05.20240502.63c3a29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/run/current-system/nixpkgs`

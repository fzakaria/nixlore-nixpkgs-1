From: "matthieusb" <matthieusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Displaylink + suspend hangs if not connected to displays
Date: Sun, 01 Sep 2024 16:21:43 +0000
Message-ID: <281104.c2323414392@nixpkgs.nixlore.dev>
In-Reply-To: <281104@nixpkgs.nixlore.dev>
References: <281104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281104#issuecomment-2323414392
X-GitHub-Login: matthieusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been experimenting the same issues since today, as I added DisplayLink support to my MSI GF63 Thin 10SCSR laptop.

For information, here is my nixos system metadata:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.05 (Uakari), 24.05.4326.36bae4507766`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nix-snapd, nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

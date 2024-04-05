From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sof-firmware-2024.03
Date: Fri, 05 Apr 2024 06:07:04 +0000
Message-ID: <301722.c2039016549@nixpkgs.nixlore.dev>
In-Reply-To: <301722@nixpkgs.nixlore.dev>
References: <301722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301722#issuecomment-2039016549
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not specific to kernel 6.8, also an issue on 6.7.12:
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.12, NixOS, 24.05 (Uakari), 24.05.20240404.d5da6da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0ya1bmcv1wz9aaqm4kqd81xf6lj162qx-zgbsrwmv78jc9l40jd3lbv2ggmbjq9zp-source`
```

From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyseerr 1.9.2 crashes complaining about uv_os_homedir
Date: Sun, 07 Jul 2024 23:23:01 +0000
Message-ID: <325343.c2212612997@nixpkgs.nixlore.dev>
In-Reply-To: <325343@nixpkgs.nixlore.dev>
References: <325343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325343#issuecomment-2212612997
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HI, I use 1.9.2 and I cannot reproduce the error. Does the service crash directly when it starts?

```bash
$> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240704.c0d0be0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-rc1`
 - channels(camille): `"nixos"`
 - channels(root): `""`
 - nixpkgs: `/nix/store/gwdrgcmnnxji8laxiv7zyhi8s1iijcgw-source`
```

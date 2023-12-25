From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] normcap: 0.4.4 -> 0.5.4
Date: Mon, 25 Dec 2023 13:11:46 +0000
Message-ID: <275063.c1868979810@nixpkgs.nixlore.dev>
In-Reply-To: <275063@nixpkgs.nixlore.dev>
References: <275063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275063#issuecomment-1868979810
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried it and it builds and runs fine both on master ( 74b1db5164643b0165a9ad32a372d581c6ce9a80 ) and on nixos-unstable for me.

My machines:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05.20231222.6df37dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/55ql4j8d47xjvfa8xggjddgfwny4n9j7-source`
```

and

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8-2-cachyos, EndeavourOS, noversion, 2023.03.06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/61gw1axgxrvx0bnxv2dla6zhkgwv45zr-source`

```

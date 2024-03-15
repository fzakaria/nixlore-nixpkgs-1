From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes on launch
Date: Fri, 15 Mar 2024 02:53:56 +0000
Message-ID: <283746.c1998850084@nixpkgs.nixlore.dev>
In-Reply-To: <283746@nixpkgs.nixlore.dev>
References: <283746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283746#issuecomment-1998850084
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue as well
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52-valve19, NixOS, 24.05 (Uakari), 24.05.20240306.9df3e30`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/gig8j85kj7ybjy3ksn6k3aich8j2k59y-source`
```

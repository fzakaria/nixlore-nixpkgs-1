From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm and yarn installation hangs and does not appear in processes (Node.js)
Date: Fri, 06 Dec 2024 12:31:13 +0000
Message-ID: <359376.c2523118009@nixpkgs.nixlore.dev>
In-Reply-To: <359376@nixpkgs.nixlore.dev>
References: <359376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359376#issuecomment-2523118009
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like a duplicate of #353709. Try updating your kernel

I confirm this is occurring in kernal 6.6.59 by building `modrinth-app`. 

nix-info:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241105.a04d33c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/2dnhi8i27vs99rmn2zn3sibhis4jggxf-source`
```

From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hatch check phase fails on darwin
Date: Fri, 12 Apr 2024 00:06:28 +0000
Message-ID: <287216.c2050743087@nixpkgs.nixlore.dev>
In-Reply-To: <287216@nixpkgs.nixlore.dev>
References: <287216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287216#issuecomment-2050743087
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds for me on d8b125efc00a75fa2ec3a60c0eebda1fe9040951

```
nix-build -A hatch
/nix/store/mkil23iq9094scpzj9jgwpj97m68jd0m-hatch-1.9.0
```

```
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25, NixOS, 24.05 (Uakari), 24.05.20240408.c740c98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/0b6mqpvbawn45av081jx1k9w1aws7bg9-source`

```

EDIT:   i see this issue for darwin, but https://github.com/NixOS/nixpkgs/pull/283065#issuecomment-1935702102 wasn't specific

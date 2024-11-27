From: "alienzj" <alienzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.streamlit
Date: Wed, 27 Nov 2024 09:48:01 +0000
Message-ID: <323727.c2503410611@nixpkgs.nixlore.dev>
In-Reply-To: <323727@nixpkgs.nixlore.dev>
References: <323727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323727#issuecomment-2503410611
X-GitHub-Login: alienzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue too.

```
error:
       … while calling the 'head' builtin

         at /nix/store/ly4s3hw35dd1c2vsd694y2715pc1d2c1-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/ly4s3hw35dd1c2vsd694y2715pc1d2c1-source/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: ipython-genutils-0.2.0 not supported for interpreter python3.12
```

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.8, NixOS, 24.05 (Uakari), 24.05.20241116.e8c38b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/ly4s3hw35dd1c2vsd694y2715pc1d2c1-source`
```

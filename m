From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1password-gui: Allow Linux and Darwin versions to move separately
Date: Wed, 19 Mar 2025 17:41:41 +0000
Message-ID: <390872.c2737519145@nixpkgs.nixlore.dev>
In-Reply-To: <390872@nixpkgs.nixlore.dev>
References: <390872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390872#issuecomment-2737519145
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking branch out and trying to build locally 

```bash
nix build .#_1password-gui
error:
       … in the condition of the assert statement
         at /nix/store/k4vvph1my1w3nkrh4ih7qh21q4q4jl59-source/lib/customisation.nix:419:9:
          418|       drvPath =
          419|         assert condition;
             |         ^
          420|         drv.drvPath;

       … while evaluating the attribute 'handled'
         at /nix/store/k4vvph1my1w3nkrh4ih7qh21q4q4jl59-source/pkgs/stdenv/generic/check-meta.nix:507:7:
          506|       # or, alternatively, just output a warning message.
          507|       handled =
             |       ^
          508|         (

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: unknown channel stable

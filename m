From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positronWrapper: init a wrapper for positron-bin
Date: Wed, 28 May 2025 08:53:08 +0000
Message-ID: <405465.c2915509486@nixpkgs.nixlore.dev>
In-Reply-To: <405465@nixpkgs.nixlore.dev>
References: <405465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405465#issuecomment-2915509486
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this on aarch64-darwin

```

error: builder for '/nix/store/jsg456m0b5mk99pp5bd0xi2myrpq3cci-positron-bin-2025.05.0-75-wrapper.drv' failed with exit code 1;
       last 11 log lines:
       >
       > Builder called die: Cannot wrap '/nix/store/vwg9iqphv2cyd7vy3sw35j1yplkxrxah-positron-bin-2025.05.0-75/share/positron/positron' because it is not an executable file
       > Backtrace:
       > 7 assertExecutable /nix/store/72nbyz3zv61jqa3hyjm8068jqmy3mx7p-make-shell-wrapper-hook/nix-support/setup-hook
       > 44 makeShellWrapper /nix/store/72nbyz3zv61jqa3hyjm8068jqmy3mx7p-make-shell-wrapper-hook/nix-support/setup-hook
       > 37 makeWrapper /nix/store/72nbyz3zv61jqa3hyjm8068jqmy3mx7p-make-shell-wrapper-hook/nix-support/setup-hook
       > 24 source /private/tmp/nix-build-positron-bin-2025.05.0-75-wrapper.drv-0/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90
       > 1791 genericBuild /nix/store/zzg57b70hl8wwypci8mm6f14jspqbj11-stdenv-darwin/setup
       > 1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
       > 3 main /nix/store/vj1c3wf9c11a0qs6p3ymfvrnsdgsdcbq-source-stdenv.sh
       >
       For full logs, run:
         nix log /nix/store/jsg456m0b5mk99pp5bd0xi2myrpq3cci-positron-bin-2025.05.0-75-wrapper.drv
error: build of '/nix/store/ialjz496vnaa53ljfs6hi4s6n0hz4ibx-texlive-combined-2024.drv', '/nix/store/jsg456m0b5mk99pp5bd0xi2myrpq3cci-positron-bin-2025.05.0-75-wrapper.drv' failed
```

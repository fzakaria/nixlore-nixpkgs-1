From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnu-cobol: move to pkgs/by-name, rename to gnucobol, nixfmt, add NIST test suite
Date: Tue, 17 Sep 2024 19:50:36 +0000
Message-ID: <341303.c2356769049@nixpkgs.nixlore.dev>
In-Reply-To: <341303@nixpkgs.nixlore.dev>
References: <341303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341303#issuecomment-2356769049
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gnucobol> make[1]: Leaving directory '/build/gnucobol-3.2/tests'
gnucobol>        IDENTIFICATION DIVISION.
gnucobol>        PROGRAM-ID. HELLO.
gnucobol>
gnucobol>        PROCEDURE DIVISION.
gnucobol>        DISPLAY "Hello, COBOL!".
gnucobol>        STOP RUN.
gnucobol> Hello, COBOL!
gnucobol> installCheckPhase completed in 20 minutes 58 seconds
┏━ Dependency Graph:
┃ ┌─ ↓ ✔ libtool-2.4.7
┃ ├─ ↓ ✔ stdenv-linux
┃ │  ┌─ ↓ ✔ luaotfload-3.28
┃ │  ├─ ↓ ✔ luatex-69182
┃ │  │        ┌─ ↓ ✔ gcc-wrapper-13.3.0
┃ │  │     ┌─ ↓ ✔ perl-5.38.2-env
┃ │  │  ┌─ ↓ ✔ texlive.infra-69740-tlpdb-70616
┃ │  ├─ ↓ ✔ texlive-scripts-70585
┃ ├─ ↓ ✔ texlive-2023-env
┃ ├─ ✔ newcob.val.tar.gz ⏱ 4s
┃ ✔ gnucobol-3.2 ⏱ 21m54s
┣━━━ Builds          │ Downloads         │ Host
┃        │ ✔ 2 │     │     │       │     │ localhost
┃        │     │     │     │ ↓ 260 │     │ https://cache.nixos.org
┗━ ∑ ⏵ 0 │ ✔ 2 │ ⏸ 0 │ ↓ 0 │ ↓ 260 │ ⏸ 0 │ Finished at 19:42:20 after 22m19s

[kiike@builder-arm-1:~/nixpkgs]$ nix-info
system: "aarch64-linux", multi-user?: yes, version: nix-env (Nix) 2.18.2, nixpkgs: /nix/store/7a56nns2g9wnic8d2yd1np1wj5y8z9y9-source
```

All green on aarch64-linux too!

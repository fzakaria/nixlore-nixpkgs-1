From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnu-cobol: move to pkgs/by-name, rename to gnucobol, nixfmt, add NIST test suite
Date: Tue, 17 Sep 2024 18:46:04 +0000
Message-ID: <341303.c2356651168@nixpkgs.nixlore.dev>
In-Reply-To: <341303@nixpkgs.nixlore.dev>
References: <341303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341303#issuecomment-2356651168
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gnucobol> make[3]: Leaving directory '/build/gnucobol-3.2/tests/cobol85'
gnucobol> make[2]: Leaving directory '/build/gnucobol-3.2/tests/cobol85'
gnucobol> make[1]: Leaving directory '/build/gnucobol-3.2/tests'
gnucobol>        IDENTIFICATION DIVISION.
gnucobol>        PROGRAM-ID. HELLO.
gnucobol>
gnucobol>        PROCEDURE DIVISION.
gnucobol>        DISPLAY "Hello, COBOL!".
gnucobol>        STOP RUN.
gnucobol> Hello, COBOL!
gnucobol> installCheckPhase completed in 8 minutes 26 seconds
┏━ Dependency Graph:
┃    ┌─ ↓ ✔ luaotfload-3.28
┃    ├─ ↓ ✔ luatex-69182
┃    ├─ ↓ ✔ texlive-scripts-70585
┃    │           ┌─ ↓ ✔ perl-5.38.2-env
┃    │        ┌─ ↓ ✔ texlive.infra-69740-tlpdb-70616
┃    │     ┌─ ↓ ✔ texlive-2023-env-texmfdist
┃    │  ┌─ ↓ ✔ texlive-2023-env-texmfroot
┃    ├─ ↓ ✔ fonts.conf
┃ ┌─ ↓ ✔ texlive-2023-env
┃ ├─ ✔ newcob.val.tar.gz ⏱ 4s
┃ ✔ gnucobol-3.2 ⏱ 9m0s
┣━━━ Builds          │ Downloads         │ Host
┃        │ ✔ 2 │     │     │       │     │ localhost
┃        │     │     │     │ ↓ 164 │     │ https://cache.nixos.org
┗━ ∑ ⏵ 0 │ ✔ 2 │ ⏸ 0 │ ↓ 0 │ ↓ 164 │ ⏸ 0 │ Finished at 20:43:42 after 9m19s
```

Building fine on x86_64-linux. Thanks for re-submitting the changes!

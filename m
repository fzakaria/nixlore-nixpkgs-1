From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zsh-fzf-tab
Date: Tue, 28 Nov 2023 07:52:20 +0000
Message-ID: <270575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270575
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build zsh-fzf-tab

### Build log
```
$ nix-build -A zsh-fzf-tab
...
make[3]: Leaving directory '/private/tmp/nix-build-zsh-fzf-tab-unstable-2023-06-11.drv-0/source/modules/Src'
Updated `zsh.mdh'.
make -f Makemod prefix='/usr/local' exec_prefix='/usr/local' bindir='/usr/local/bin' libdir='/usr/local/lib' MODDIR='/usr/local/lib/zsh/5.3.1-dev-0' infodir='/usr/local/share/info' mandir='/usr/local/share/man' datadir='/usr/local/share' fndir='/usr/local/share/zsh/5.3.1-dev-0/functions' htmldir='/usr/local/share/zsh/htmldoc' runhelpdir='/usr/local/share/zsh/5.3.1-dev-0/help' CC='clang' CPPFLAGS='' DEFS='-DHAVE_CONFIG_H' CFLAGS='-Wall -Wmissing-prototypes -O2' LDFLAGS='-Wl,-x' EXTRA_LDFLAGS='-rdynamic' DLCFLAGS='-fno-common' DLLDFLAGS='-bundle -flat_namespace -undefined suppress' LIBLDFLAGS='' EXELDFLAGS='' LIBS='-ldl -lncursesw -lm  -lc' DL_EXT='so' DLLD='clang' AWK='gawk' ANSI2KNR=': ansi2knr' YODL=': yodl ' YODL2TXT=': yodl2txt' YODL2HTML=': yodl2html' FUNCTIONS_INSTALL='' tzsh='zsh' prep
make[3]: Entering directory '/private/tmp/nix-build-zsh-fzf-tab-unstable-2023-06-11.drv-0/source/modules/Src'
make[3]: Leaving directory '/private/tmp/nix-build-zsh-fzf-tab-unstable-2023-06-11.drv-0/source/modules/Src'
echo 'timestamp for *.mdd files' > ../Src/modules.stamp
make[2]: Leaving directory '/private/tmp/nix-build-zsh-fzf-tab-unstable-2023-06-11.drv-0/source/modules/Src'
make[2]: Entering directory '/private/tmp/nix-build-zsh-fzf-tab-unstable-2023-06-11.drv-0/source/modules/Src'
make[2]: Leaving directory '/private/tmp/nix-build-zsh-fzf-tab-unstable-2023-06-11.drv-0/source/modules/Src'
make[1]: Leaving directory '/private/tmp/nix-build-zsh-fzf-tab-unstable-2023-06-11.drv-0/source/modules/Src'
/private/tmp/nix-build-zsh-fzf-tab-unstable-2023-06-11.drv-0/source
installing
install: cannot stat 'modules/Src/aloxaf/fzftab.so': No such file or directory
error: builder for '/nix/store/fyhgc32abzfrzax2fcys9nqs5l8wrk4q-zsh-fzf-tab-unstable-2023-06-11.drv' failed with exit code 1
```
Full log here: https://gist.github.com/deejayem/60d391c38073fb2bd1de74375a7889c3

### Additional context

Add any other context about the problem here.

### Notify maintainers
@Vonfry

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.1.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(djm): `"home-manager, nixpkgs, unstable"`
 - nixpkgs: `/Users/djm/.nix-defexpr/channels/nixpkgs`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270575

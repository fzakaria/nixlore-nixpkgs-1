From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.ponyc
Date: Wed, 17 Jan 2024 18:07:44 +0000
Message-ID: <281592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281592
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. nix build .#pkgsMusl.ponyc

### Build log

```
[  8%] Completed 'gbenchmark'
[  8%] Built target gbenchmark
make[1]: *** [Makefile:156: all] Error 2
make[1]: Leaving directory '/build/source/build/build_libs'
make: *** [Makefile:171: libs] Error 2
/nix/store/gywylakb2hqf96wjsg4qzh5g63kacyj3-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```
Log file: [pkgsMusl.ponyc-0.54.txt](https://github.com/NixOS/nixpkgs/files/13966965/pkgsMusl.ponyc-0.54.txt)


### Additional context


### Notify maintainers

@kamilchm @patternspandemic @redvers

### PR for marking broken:

* https://github.com/NixOS/nixpkgs/pull/281641

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281592

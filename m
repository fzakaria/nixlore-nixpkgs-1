From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gdal ([javac] error: Source option 7 is no longer supported. Use 8 or later)
Date: Mon, 11 Mar 2024 10:15:08 +0000
Message-ID: <294940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294940
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *gdal*

### Build log
```
gdal> java/overview-tree.html
gdal> [100%] Generating gdal.jar, build/maven/gdal-3.8.4.jar, build/maven/gdal-3.8.4-sources.jar, build/maven/gdal-3.8.4.pom, build/maven/gdal-3.8.4-javadoc.jar
gdal> Buildfile: /build/source/swig/java/build.xml
gdal>
gdal> init:
gdal>      [echo] version = 3.8.4
gdal>
gdal> compile:
gdal>     [mkdir] Created dir: /build/source/build/swig/java/build/classes
gdal>     [javac] Compiling 88 source files to /build/source/build/swig/java/build/classes
gdal>     [javac] warning: [options] bootstrap class path not set in conjunction with -source 7
gdal>     [javac] error: Source option 7 is no longer supported. Use 8 or later.
gdal>     [javac] error: Target option 7 is no longer supported. Use 8 or later.
gdal>
gdal> BUILD FAILED
gdal> /build/source/swig/java/build.xml:25: Compile failed; see the compiler error output for details.
gdal>
gdal> Total time: 0 seconds
gdal> make[2]: *** [swig/java/CMakeFiles/java_binding.dir/build.make:107: swig/java/gdal.jar] Error 1
gdal> make[1]: *** [CMakeFiles/Makefile2:10036: swig/java/CMakeFiles/java_binding.dir/all] Error 2
gdal> make[1]: *** Waiting for unfinished jobs....
```
### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/imd120fan53pgy6qi6kra0q15v5kn6dn-nix-info
copying path '/nix/store/imd120fan53pgy6qi6kra0q15v5kn6dn-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.80, NixOS, 23.11 (Tapir), 23.11.20240305.880992d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/home/imincik/.cache/nixpkgs-review/pr-294874/nixpkgs`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294940

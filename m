From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.owslib: 0.29.3 -> 0.30.0
Date: Mon, 11 Mar 2024 10:12:15 +0000
Message-ID: <294874.c1988049938@nixpkgs.nixlore.dev>
In-Reply-To: <294874@nixpkgs.nixlore.dev>
References: <294874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294874#issuecomment-1988049938
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDAL build is failing on JAVA bindings build error

```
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
``` 

Issue created https://github.com/NixOS/nixpkgs/issues/294940

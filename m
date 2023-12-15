From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 20:54:39 +0000
Message-ID: <272380.c1858475157@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858475157
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fastddsgen fails to build. Am I doing something wrong?
```
$ nix build github:NixOS/nixpkgs/pull/272380/head#fastddsgen
...
Daemon will be stopped at the end of the build 
> Task :buildIDLParser FAILED

FAILURE: Build failed with an exception.

* Where:
Build file '/build/source/thirdparty/idl-parser/build.gradle' line: 70

* What went wrong:
Could not determine the dependencies of task ':idl-parser:jar'.
> Could not resolve all files for configuration ':idl-parser:runtimeClasspath'.
   > Could not find org.antlr:antlr4:4.5.
     Searched in the following locations:
       - https://repo.maven.apache.org/maven2/org/antlr/antlr4/4.5/antlr4-4.5.pom
     If the artifact you are trying to retrieve can be found in the repository but without metadata in 'Maven POM' format, you need to adjust the 'metadataSources { ... }' of the repository declaration.
...
```

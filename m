From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdutf: init at 4.0.5
Date: Wed, 29 Nov 2023 05:32:45 +0000
Message-ID: <270395.r1754483309@nixpkgs.nixlore.dev>
In-Reply-To: <270395@nixpkgs.nixlore.dev>
References: <270395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270395#pullrequestreview-1754483309
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails to build on darwin

```
[ 14%] Linking CXX executable sutf
ld: unknown option: --gc-sections
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [tools/CMakeFiles/sutf.dir/build.make:98: tools/sutf] Error 1
make[1]: *** [CMakeFiles/Makefile2:2304: tools/CMakeFiles/sutf.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 14%] Linking CXX static library libsimdutf_tests_helpers.a
[ 14%] Built target simdutf_tests_helpers
make: *** [Makefile:136: all] Error 2
error: boost::bad_format_string: format-string is ill-formed
```

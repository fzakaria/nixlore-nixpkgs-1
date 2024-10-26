From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Sat, 26 Oct 2024 19:34:31 +0000
Message-ID: <338264.c2439713676@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2439713676
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I'm hitting
```
ERROR: /build/bazel_UkqwKL5c/out/external/rules_java~~toolchains~remote_java_tools/BUILD:154:10: Creating runfiles tree bazel-out/aarch64-opt-exec-ST-fad1763555eb/bin/external/rules_java~~toolchains~remote_java_tools/ijar_cc_binary.runfiles [for tool] failed: build-runfiles failed: error executing <shell command> command 

...  java.io.IOException: Cannot run program "/build/bazel_UkqwKL5c/archive/build-runfiles" (in directory "/build/bazel_UkqwKL5c/out/execroot/_main"): error=2, No such file or directory: java.io.IOException: Cannot run program "/build/bazel_UkqwKL5c/archive/build-runfiles" (in directory "/build/bazel_UkqwKL5c/out/execroot/_main"): error=2, No such file or directory
```
on `aarch64-linux` when building `bazel_7`, will try to debug later

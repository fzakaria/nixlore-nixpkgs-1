From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_7: 7.6.3 -> 7.6.4
Date: Mon, 05 Feb 2024 21:00:35 +0000
Message-ID: <286511.c1928085462@nixpkgs.nixlore.dev>
In-Reply-To: <286511@nixpkgs.nixlore.dev>
References: <286511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286511#issuecomment-1928085462
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openjfx-modular-sdk-17.0.6+3` fails with:

```
make: *** [Makefile:111: all] Error 2

> Task :web:compileNativeLinux FAILED

FAILURE: Build failed with an exception.

* Where:
Build file '/build/source/build.gradle' line: 3515

* What went wrong:
Execution failed for task ':web:compileNativeLinux'.
> Process 'command 'perl'' finished with non-zero exit value 2
```

Though whether that’s related to the Gradle bump, I don’t know.

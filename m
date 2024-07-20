From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gradle:_8.8_=E2=86=92_8.10?=
Date: Sat, 20 Jul 2024 15:35:57 +0000
Message-ID: <327853.c2241186440@nixpkgs.nixlore.dev>
In-Reply-To: <327853@nixpkgs.nixlore.dev>
References: <327853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327853#issuecomment-2241186440
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Ghidra build failure is:

```
> Task :init FAILED
Caching disabled for task ':init' because:
  Build cache is disabled
Task ':init' is not up-to-date because:
  Task has not declared any outputs despite executing actions.

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':init'.
> Aborting build initialization due to existing files in the project directory: '/build/source'.

* Try:
> Remove any existing files in the project directory and run the init task again.
> Enable the --overwrite option to allow existing files to be overwritten.
> Run with --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.
```

Possible cause: gradle/gradle#21867.

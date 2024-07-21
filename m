From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gradle:_8.8_=E2=86=92_8.10?=
Date: Sun, 21 Jul 2024 18:53:08 +0000
Message-ID: <327853.c2241741192@nixpkgs.nixlore.dev>
In-Reply-To: <327853@nixpkgs.nixlore.dev>
References: <327853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327853#issuecomment-2241741192
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is from ghidra on master:

```
ghidra> > Configure project :
ghidra> Gradle: 8.8
ghidra> Python3 command:  python3 (version 3.12)
ghidra> Python3 pip version: 24.0
ghidra> OS: Linux
ghidra> Arch: amd64 (gradle: x86-64)
ghidra> Using platform: linux_x86_64
ghidra> 
ghidra> > Configure project :Debugger-agent-dbgeng
ghidra> WARNING: dbgmodel.tlb omitted from ghidradbg python package
ghidra> 
ghidra> > Task :init SKIPPED
ghidra> The build file 'build.gradle' already exists. Skipping build initialization.
ghidra> 
ghidra> Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.
```

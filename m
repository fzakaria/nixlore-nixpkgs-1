From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems, test.cross.sanity: add test case for #264989
Date: Thu, 02 Nov 2023 10:46:32 +0000
Message-ID: <264992.c1790491602@nixpkgs.nixlore.dev>
In-Reply-To: <264992@nixpkgs.nixlore.dev>
References: <264992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264992#issuecomment-1790491602
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fail with

```
bash-5.2-p15-x86_64-unknown-linux-gnu> checking for x86_64-unknown-linux-gnu-gcc... x86_64-unknown-linux-gnu-gcc
bash-5.2-p15-x86_64-unknown-linux-gnu> checking whether the C compiler works... no
bash-5.2-p15-x86_64-unknown-linux-gnu> configure: error: in `/build/bash-5.2':
bash-5.2-p15-x86_64-unknown-linux-gnu> configure: error: C compiler cannot create executables
bash-5.2-p15-x86_64-unknown-linux-gnu> See `config.log' for more details
error: build of '/nix/store/fxlhkfq8lax6f2jmsh59vl4q8m8ig7az-bash-5.2-p15-x86_64-unknown-linux-gnu.drv' on 'ssh://root@192.168.22.101' failed: builder for '/nix/store/fxlhkfq8lax6f2jmsh59vl4q8m8ig7az-bash-5.2-p15-x86_64-unknown-linux-gnu.drv' failed with exit code 77
error: builder for '/nix/store/fxlhkfq8lax6f2jmsh59vl4q8m8ig7az-bash-5.2-p15-x86_64-unknown-linux-gnu.drv' failed with exit code 1;
       last 10 log lines:
       > checking build system type... x86_64-unknown-linux-gnu
       > checking host system type... x86_64-unknown-linux-gnu
       >
       > Beginning configuration for bash-5.2-release for x86_64-unknown-linux-gnu
       >
       > checking for x86_64-unknown-linux-gnu-gcc... x86_64-unknown-linux-gnu-gcc
       > checking whether the C compiler works... no
       > configure: error: in `/build/bash-5.2':
       > configure: error: C compiler cannot create executables
       > See `config.log' for more details
       For full logs, run 'nix log /nix/store/fxlhkfq8lax6f2jmsh59vl4q8m8ig7az-bash-5.2-p15-x86_64-unknown-linux-gnu.drv'.
```

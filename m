From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.libiio
Date: Mon, 01 Apr 2024 15:18:00 +0000
Message-ID: <271226.c2029932912@nixpkgs.nixlore.dev>
In-Reply-To: <271226@nixpkgs.nixlore.dev>
References: <271226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271226#issuecomment-2029932912
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using #299623 I tried to build `pkgsStatic.libiio`. perl builds fine now, but `avahi`, still doesn't:

```
checking for the pthreads library -lpthreads... no
checking whether pthreads work without any flags... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking if more special flags are required for pthreads... no
checking whether to check for GCC pthread/shared inconsistencies... yes
checking whether -pthread is sufficient with -shared... no
checking whether -lpthread fixes that... no
checking whether -lc_r fixes that... no
configure: WARNING: Impossible to determine how to use pthreads with shared libraries
configure: error: Missing POSIX Threads support
error: builder for '/nix/store/xwabhjadkicb5zhvkgjlpbyflzrjq3b3-avahi-static-x86_64-unknown-linux-musl-0.8.drv' failed with exit code 1
```

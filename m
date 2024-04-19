From: "matheus23" <matheus23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: fix NDK toolchains
Date: Fri, 19 Apr 2024 07:12:27 +0000
Message-ID: <300386.c2065900952@nixpkgs.nixlore.dev>
In-Reply-To: <300386@nixpkgs.nixlore.dev>
References: <300386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300386#issuecomment-2065900952
X-GitHub-Login: matheus23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a nix newbe on NixOS, trying to get Tauri in the android emulator to work.

Before this PR:
```
/nix/store/clnxi2n37rwxrp47nnv3ajrfwkrva7ih-androidsdk/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/bin/clang: error while loading shared libraries: libc++.so.1: cannot open shared object file: No such file or directory
```

After this PR - I'm not getting this error anymore :)

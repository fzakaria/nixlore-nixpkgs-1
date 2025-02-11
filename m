From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.34.02 -> 6.34.04
Date: Tue, 11 Feb 2025 13:45:51 +0000
Message-ID: <367549.c2650874012@nixpkgs.nixlore.dev>
In-Reply-To: <367549@nixpkgs.nixlore.dev>
References: <367549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367549#issuecomment-2650874012
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[31mCMake Error at /tmp/nix-build-root-6.34.04.drv-0/root-6.34.04/build/AFTERIMAGE-prefix/src/AFTERIMAGE-stamp/AFTERIMAGE-build-Release.cmake:49 (message):
  Command failed: 2

   'make'

  See also

    /tmp/nix-build-root-6.34.04.drv-0/root-6.34.04/build/AFTERIMAGE-prefix/src/AFTERIMAGE-stamp/AFTERIMAGE-build-*.log

[0m
make[2]: *** [CMakeFiles/AFTERIMAGE.dir/build.make:86: AFTERIMAGE-prefix/src/AFTERIMAGE-stamp/AFTERIMAGE-build] Error 1
make[1]: *** [CMakeFiles/Makefile2:6251: CMakeFiles/AFTERIMAGE.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
issues like that was the reason to have libAfterImage 8116ead19bf63cdc496d1409219825fe8cad2678

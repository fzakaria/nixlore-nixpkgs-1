From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: flycast
Date: Thu, 05 Jun 2025 16:49:35 +0000
Message-ID: <414098.c2945235870@nixpkgs.nixlore.dev>
In-Reply-To: <414098@nixpkgs.nixlore.dev>
References: <414098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414098#issuecomment-2945235870
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still not building properly for NixOS 25.05 (stable). It still builds Flycast 2.4, and not 2.5. Same error:

```
make[2]: *** [CMakeFiles/flycast.dir/build.make:2585: CMakeFiles/flycast.dir/core/network/miniupnp.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:522: CMakeFiles/flycast.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/r3jh2pnywygygp1ajhwfzc5glcxk08jm-flycast-2.4.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/ab8rvz734b48r4rjacv4fh703cmnig9a-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j8pdapdrm7h42n43r4zazcgzl9xcph5j-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qamj50hz4qs4yayrii1hjq253jcx9c7c-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d9hhn37wx4766y099mkim589arjimrjz-nixos-system-nixos-25.05.803396.8f1b52b04f2c.drv' failed to build

```

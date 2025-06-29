From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: bump electron version
Date: Sun, 29 Jun 2025 14:28:50 +0000
Message-ID: <419913.c3016750512@nixpkgs.nixlore.dev>
In-Reply-To: <419913@nixpkgs.nixlore.dev>
References: <419913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419913#issuecomment-3016750512
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on macOS, there seems to be something wrong with texlive
> 
> ```
> /nix/store/hiqmcggcgrz8mrbhpla7ik1bjvmm9yxp-texlive-bin-big-2025/lib/libtexluajit.2.dylib -compatibility_version 4 -current_version 4.81742 -Wl,-single_module
> ld: malformed 64-bit a.b.c.d.e version number: 4.81742
> clang: �[0;1;31merror: �[0m�[1mlinker command failed with exit code 1 (use -v to see invocation)�[0m
> make[5]: *** [Makefile:1075: libtexluajit.la] Error 1
> make[5] : on quitte le répertoire « /private/tmp/nix-build-texlive-bin-big-2025.drv-0/texlive-20250308-source/WorkDir/libs/luajit »
> make[4]: *** [Makefile:1312: all-recursive] Error 1
> make[4] : on quitte le répertoire « /private/tmp/nix-build-texlive-bin-big-2025.drv-0/texlive-20250308-source/WorkDir/libs/luajit »
> make[3]: *** [Makefile:859: all] Error 2
> make[3] : on quitte le répertoire « /private/tmp/nix-build-texlive-bin-big-2025.drv-0/texlive-20250308-source/WorkDir/libs/luajit »
> make[2]: *** [Makefile:913: recurse] Error 1
> make[2] : on quitte le répertoire « /private/tmp/nix-build-texlive-bin-big-2025.drv-0/texlive-20250308-source/WorkDir/libs »
> make[1]: *** [Makefile:484: all-recursive] Error 1
> make[1] : on quitte le répertoire « /private/tmp/nix-build-texlive-bin-big-2025.drv-0/texlive-20250308-source/WorkDir/libs »
> make: *** [Makefile:580: all-recursive] Error 1
> ```

but that seems to be the case on master as well currently

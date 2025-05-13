From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtsvg. Qt introduced by sdl3 dependency.
Date: Tue, 13 May 2025 08:40:02 +0000
Message-ID: <400479.c2875565467@nixpkgs.nixlore.dev>
In-Reply-To: <400479@nixpkgs.nixlore.dev>
References: <400479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400479#issuecomment-2875565467
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/sxwa743vhjc53rn7b9gawwc7vsi22cwj-psqlodbc-aarch64-unknown-linux-gnu-17.00.0002.drv' failed with exit code 1;
       last 25 log lines:
       > checking for aarch64-unknown-linux-gnu-gcc option to enable C11 features... none needed
       > checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together... yes
       > checking whether make supports the include directive... yes (GNU style)
       > checking dependency style of aarch64-unknown-linux-gnu-gcc... none
       > checking for stdio.h... yes
       > checking for stdlib.h... yes
       > checking for string.h... yes
       > checking for inttypes.h... yes
       > checking for stdint.h... yes
       > checking for strings.h... yes
       > checking for sys/stat.h... yes
       > checking for sys/types.h... yes
       > checking for unistd.h... yes
       > checking for sys/time.h... yes
       > checking size of long... 8
       > checking size of long int... 8
       > checking size of void *... 8
       > checking for long long... yes
       > checking for signed char... yes
       > checking for ssize_t... yes
       > checking size of bool... 0
       > checking for size_t... yes
       > checking -Wall is a valid compile option... yes
       > checking for odbc_config... no
       > configure: error: odbc_config not found (required for unixODBC build)
       For full logs, run:
         nix log /nix/store/sxwa743vhjc53rn7b9gawwc7vsi22cwj-psqlodbc-aarch64-unknown-linux-gnu-17.00.0002.drv
```
this is another cross-compile failure. there maybe more, as there are many packages that will not build because of these failing dependencies.

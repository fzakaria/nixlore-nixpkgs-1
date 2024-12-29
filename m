From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init Mobsql, Mobroute and Transito, and update Mepo
Date: Sun, 29 Dec 2024 14:31:57 +0000
Message-ID: <335613.c2564743027@nixpkgs.nixlore.dev>
In-Reply-To: <335613@nixpkgs.nixlore.dev>
References: <335613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335613#issuecomment-2564743027
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed on Darwin for mobroute. Please fix or mark as broken
```
       > Building subPackage ./cli
       > # git.sr.ht/~mil/mobroute/cli
       > /nix/store/sf1y7x29wvp9lppx5ya9h5b42fcmxb32-go-1.23.4/share/go/pkg/tool/darwin_amd64/link: running clang failed: exit status 1
       > /nix/store/p7ck87mq20ngn4rv8w52imx4c80qj801-clang-wrapper-19.1.5/bin/clang -arch x86_64 -m64 -Wl,-headerpad,1144 -o $WORK/b001/exe/a.out /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/go.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000000.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000001.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000002.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000003.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000004.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000005.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000006.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000007.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000008.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000009.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000010.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000011.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000012.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000013.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000014.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000015.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000016.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000017.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000018.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000019.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000020.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000021.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000022.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000023.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000024.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000025.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000026.o /private/tmp/nix-build-mobroute-0.8.4.drv-0/go-link-1674977190/000027.o -lresolv -O2 -g -L/usr/local/opt/sqlite/lib -lsqlite3 -lm -O2 -g -Wl,--unresolved-symbols=ignore-in-object-files -O2 -g -lpthread -framework CoreFoundation -framework Security
       > ld: unknown option: --unresolved-symbols=ignore-in-object-files
       > clang: error: linker command failed with exit code 1 (use -v to see invocation)
       For full logs, run 'nix log /nix/store/6rss0kglv1pi1ck2xv7a72qlvhdj4wb5-mobroute-0.8.4.drv'.
```

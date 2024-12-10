From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox: 133.0 -> 133.0.3; 128.5.0esr -> 128.5.1esr
Date: Tue, 10 Dec 2024 16:37:19 +0000
Message-ID: <363898.c2532239562@nixpkgs.nixlore.dev>
In-Reply-To: <363898@nixpkgs.nixlore.dev>
References: <363898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363898#issuecomment-2532239562
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin:

```
Running phase: installCheckPhase
total 238M
drwxr-xr-x 20 _nixbld1 nixbld  640 Dec 10 13:12 .
drwxr-xr-x  7 _nixbld1 nixbld  224 Dec 10 13:12 ..
-rwxr-xr-x  1 _nixbld1 nixbld 219M Dec 10 13:12 XUL
drwxr-xr-x  3 _nixbld1 nixbld   96 Dec 10 13:12 crashreporter.app
-rwxr-xr-x  1 _nixbld1 nixbld  58K Dec 10 13:12 firefox
-rwxr-xr-x  1 _nixbld1 nixbld 881K Dec 10 13:12 libfreebl3.dylib
-rwxr-xr-x  1 _nixbld1 nixbld 8.2M Dec 10 13:12 libgkcodecs.dylib
-rwxr-xr-x  1 _nixbld1 nixbld 484K Dec 10 13:12 libipcclientcerts.dylib
-rwxr-xr-x  1 _nixbld1 nixbld 259K Dec 10 13:12 liblgpllibs.dylib
-rwxr-xr-x  1 _nixbld1 nixbld 1.7M Dec 10 13:12 libmozavcodec.dylib
-rwxr-xr-x  1 _nixbld1 nixbld 567K Dec 10 13:12 libmozavutil.dylib
-rwxr-xr-x  1 _nixbld1 nixbld 731K Dec 10 13:12 libmozglue.dylib
-rwxr-xr-x  1 _nixbld1 nixbld 3.2M Dec 10 13:12 libnss3.dylib
-rwxr-xr-x  1 _nixbld1 nixbld 670K Dec 10 13:12 libnssckbi.dylib
-rwxr-xr-x  1 _nixbld1 nixbld 713K Dec 10 13:12 libosclientcerts.dylib
-rwxr-xr-x  1 _nixbld1 nixbld 404K Dec 10 13:12 libsoftokn3.dylib
drwxr-xr-x  3 _nixbld1 nixbld   96 Dec 10 13:12 media-plugin-helper.app
-rwxr-xr-x  1 _nixbld1 nixbld 853K Dec 10 13:12 nmhproxy
-rwxr-xr-x  1 _nixbld1 nixbld  94K Dec 10 13:12 pingsender
drwxr-xr-x  3 _nixbld1 nixbld   96 Dec 10 13:12 plugin-container.app
/nix/store/pa9ix1mlf68k4pb9q796482yfrv814h4-stdenv-darwin/setup: line 1724: 67548 Abort trap: 6           "$bindir/firefox" --version

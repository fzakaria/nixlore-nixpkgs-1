From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefoxpwa : No such file or directory (os error 2)
Date: Sun, 14 Apr 2024 07:47:47 +0000
Message-ID: <302431.c2053950871@nixpkgs.nixlore.dev>
In-Reply-To: <302431@nixpkgs.nixlore.dev>
References: <302431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302431#issuecomment-2053950871
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are files and permission of this folder : 
```
:~/.local/share/firefoxpwa/runtime$ ls -al
total 197012
drwxr-xr-x 8 thatoo users      4096  5 nov.  16:17 .
drwxr-xr-x 4 thatoo users      4096 12 avril 10:23 ..
-rw-r--r-- 1 thatoo users      1323  5 nov.  16:17 active-update.xml
-rw-r--r-- 1 thatoo users       899  6 juil.  2023 application.ini
-rw-r--r-- 1 thatoo users       649  3 avril 11:41 _autoconfig.cfg
drwxr-xr-x 4 thatoo users      4096  6 juil.  2023 browser
-rwxr-xr-x 1 thatoo users    257744  6 juil.  2023 crashreporter
-rw-r--r-- 1 thatoo users      3902  6 juil.  2023 crashreporter.ini
drwxr-xr-x 3 thatoo users      4096  6 juil.  2023 defaults
-rw-r--r-- 1 thatoo users       174  6 juil.  2023 dependentlibs.list
-rwxr-xr-x 1 thatoo users     14416  6 juil.  2023 firefox
-rwxr-xr-x 1 thatoo users    716216  6 juil.  2023 firefox-bin
-rw-r--r-- 1 thatoo users      1449  6 juil.  2023 firefox-bin.sig
-rw-r--r-- 1 thatoo users      1449  6 juil.  2023 firefox.sig
drwxr-xr-x 2 thatoo users      4096  6 juil.  2023 fonts
drwxr-xr-x 3 thatoo users      4096  6 juil.  2023 gmp-clearkey
drwxr-xr-x 2 thatoo users      4096  6 juil.  2023 icons
-rwxr-xr-x 1 thatoo users    821632  6 juil.  2023 libfreeblpriv3.so
-rwxr-xr-x 1 thatoo users    367872  6 juil.  2023 libipcclientcerts.so
-rwxr-xr-x 1 thatoo users     43200  6 juil.  2023 liblgpllibs.so
-rwxr-xr-x 1 thatoo users   3872568  6 juil.  2023 libmozavcodec.so
-rwxr-xr-x 1 thatoo users    240456  6 juil.  2023 libmozavutil.so
-rwxr-xr-x 1 thatoo users     14136  6 juil.  2023 libmozgtk.so
-rwxr-xr-x 1 thatoo users    117376  6 juil.  2023 libmozsandbox.so
-rwxr-xr-x 1 thatoo users   1220328  6 juil.  2023 libmozsqlite3.so
-rwxr-xr-x 1 thatoo users     18224  6 juil.  2023 libmozwayland.so
-rwxr-xr-x 1 thatoo users    223024  6 juil.  2023 libnspr4.so
-rwxr-xr-x 1 thatoo users    707032  6 juil.  2023 libnss3.so
-rwxr-xr-x 1 thatoo users    535608  6 juil.  2023 libnssckbi.so
-rwxr-xr-x 1 thatoo users    187416  6 juil.  2023 libnssutil3.so
-rwxr-xr-x 1 thatoo users     22656  6 juil.  2023 libplc4.so
-rwxr-xr-x 1 thatoo users     14376  6 juil.  2023 libplds4.so
-rwxr-xr-x 1 thatoo users    163456  6 juil.  2023 libsmime3.so
-rwxr-xr-x 1 thatoo users    321992  6 juil.  2023 libsoftokn3.so
-rwxr-xr-x 1 thatoo users    414344  6 juil.  2023 libssl3.so
-rwxr-xr-x 1 thatoo users 155436824  6 juil.  2023 libxul.so
-rw-r--r-- 1 thatoo users      1449  6 juil.  2023 libxul.so.sig
-rwxr-xr-x 1 thatoo users   1575568  6 juil.  2023 minidump-analyzer
-rw-r--r-- 1 thatoo users  32713148  6 juil.  2023 omni.ja
-rwxr-xr-x 1 thatoo users    773536  6 juil.  2023 pingsender
-rw-r--r-- 1 thatoo users       167  6 juil.  2023 platform.ini
-rwxr-xr-x 1 thatoo users    707936  6 juil.  2023 plugin-container
-rw-r--r-- 1 thatoo users      1449  6 juil.  2023 plugin-container.sig
-rw-r--r-- 1 thatoo users      1960  6 juil.  2023 precomplete
-rw-r--r-- 1 thatoo users         0  6 juil.  2023 removed-files
-rw-r--r-- 1 thatoo users       825  6 juil.  2023 Throbber-small.gif
-rwxr-xr-x 1 thatoo users     97576  6 juil.  2023 updater
-rw-r--r-- 1 thatoo users       638  6 juil.  2023 updater.ini
drwxr-xr-x 4 thatoo users      4096 16 oct.  10:31 updates
-rw-r--r-- 1 thatoo users       132  6 juil.  2023 update-settings.ini
-rw-r--r-- 1 thatoo users      4309 16 oct.  10:31 updates.xml
```

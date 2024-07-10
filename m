From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: 5.5.1 -> 5.12.2
Date: Wed, 10 Jul 2024 16:39:44 +0000
Message-ID: <320566.c2220991826@nixpkgs.nixlore.dev>
In-Reply-To: <320566@nixpkgs.nixlore.dev>
References: <320566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320566#issuecomment-2220991826
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs.
```log
┏━ 1 Errors: 
┃ error: builder for '/nix/store/k806ckwsfn533z4948mbbmfmn11566q1-source.drv' failed with exit code 1;
┃        last 25 log lines:
┃        > remote: Total 743 (delta 121), reused 339 (delta 51), pack-reused 0
┃        > Receiving objects: 100% (743/743), 2.36 MiB | 431.00 KiB/s, done.
┃        > Resolving deltas: 100% (121/121), done.
┃        > Cloning into '/nix/store/dvb0lbmry9qf1yhh379gyb5iy2ndg3d5-source/libraries/cmake/source/util-linux/src'...
┃        > remote: Enumerating objects: 3210, done.
┃        > remote: Counting objects: 100% (3210/3210), done.
┃        > remote: Compressing objects: 100% (2703/2703), done.
┃        > remote: Total 3210 (delta 434), reused 1746 (delta 181), pack-reused 0
┃        > Receiving objects: 100% (3210/3210), 12.08 MiB | 1.21 MiB/s, done.
┃        > Resolving deltas: 100% (434/434), done.
┃        > Cloning into '/nix/store/dvb0lbmry9qf1yhh379gyb5iy2ndg3d5-source/libraries/cmake/source/libcryptsetup/src'...
┃        > remote: Enumerating objects: 553, done.
┃        > remote: Counting objects: 100% (553/553), done.
┃        > remote: Compressing objects: 100% (502/502), done.
┃        > remote: Total 553 (delta 112), reused 368 (delta 49), pack-reused 0 (from 0)
┃        > Receiving objects: 100% (553/553), 11.35 MiB | 580.00 KiB/s, done.
┃        > Resolving deltas: 100% (112/112), done.
┃        > Cloning into '/nix/store/dvb0lbmry9qf1yhh379gyb5iy2ndg3d5-source/libraries/cmake/source/librdkafka/src'...
┃        > fatal: could not read Username for 'https://github.com': No such device or address
┃        > fatal: clone of 'https://github.com/edenhill/librdkafka' into submodule path '/nix/store/dvb0lbmry9qf1yhh379gyb5iy2ndg3d5-source/libraries/cmake/source/librdka…
┃        > Failed to clone 'libraries/cmake/source/librdkafka/src'. Retry scheduled
┃        > Cloning into '/nix/store/dvb0lbmry9qf1yhh379gyb5iy2ndg3d5-source/libraries/cmake/source/librdkafka/src'...
┃        > fatal: could not read Username for 'https://github.com': No such device or address
┃        > fatal: clone of 'https://github.com/edenhill/librdkafka' into submodule path '/nix/store/dvb0lbmry9qf1yhh379gyb5iy2ndg3d5-source/libraries/cmake/source/librdka…
┃        > Failed to clone 'libraries/cmake/source/librdkafka/src' a second time, aborting
┃        For full logs, run 'nix log /nix/store/k806ckwsfn533z4948mbbmfmn11566q1-source.drv'.
```

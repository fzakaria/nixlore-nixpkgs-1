From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvAdapters.overrideSDK: propagate SDK override to bintools.
Date: Tue, 14 Nov 2023 12:06:24 +0000
Message-ID: <265139.r1729588460@nixpkgs.nixlore.dev>
In-Reply-To: <265139@nixpkgs.nixlore.dev>
References: <265139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265139#pullrequestreview-1729588460
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build `mupdf` (smallest app I could think of) on x86_64-darwin, I get an error when building libdeflate:

```
[ 79%] Built target libdeflate_shared                                           
[ 82%] Linking C static library libdeflate.a
Error running link command: No such file or directory
make[2]: *** [CMakeFiles/libdeflate_static.dir/build.make:258: libdeflate.a] Err
or 2
make[1]: *** [CMakeFiles/Makefile2:104: CMakeFiles/libdeflate_static.dir/all] Er
ror 2
make: *** [Makefile:124: all] Error 2
error: builder for '/nix/store/8m7zdjbj0gi3p61658lps42b04439bnn-libdeflate-1.19.
drv' failed with exit code 2
```

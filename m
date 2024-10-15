From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngs: init at 0.2.16
Date: Tue, 15 Oct 2024 09:21:33 +0000
Message-ID: <345886.c2413356105@nixpkgs.nixlore.dev>
In-Reply-To: <345886@nixpkgs.nixlore.dev>
References: <345886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345886#issuecomment-2413356105
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't seem to build properly, here's the relevant log:
> 
> ```
> build flags: -j12 SHELL=/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash
> [ 14%] Generating syntax.include
> [ 14%] Generating errno.include
> [ 21%] Generating pcre_constants.include
> [ 28%] Generating stdlib.ngs.h
> /nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash: line 1: /build/source/build-scripts/make-errno-include.sh: cannot execute: required file not found
> make[2]: *** [CMakeFiles/ngs.dir/build.make:89: errno.include] Error 127
> make[2]: *** Deleting file 'errno.include'
> make[2]: *** Waiting for unfinished jobs....
> make[1]: *** [CMakeFiles/Makefile2:84: CMakeFiles/ngs.dir/all] Error 2
> make[1]: *** Waiting for unfinished jobs....
> [ 28%] Built target man
> make: *** [Makefile:146: all] Error 2
> ```

Thank you for checking to build. What the platform did build this package on?

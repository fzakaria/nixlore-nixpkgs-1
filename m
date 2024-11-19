From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Tue, 19 Nov 2024 06:21:24 +0000
Message-ID: <327052.c2484798692@nixpkgs.nixlore.dev>
In-Reply-To: <327052@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#issuecomment-2484798692
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
fstar-ulib> ../bin/fstar.exe --warn_error @271-330@247   --use_hints --cache_dir .cache --hint_dir .cache --silent --cache_checked_modules --odir _output @.depend.rsp --output_deps_to .depend
fstar-ulib> make[1]: Circular .cache/FStar.Real.fsti.checked <- .cache/FStar.Real.fsti.checked dependency dropped.
fstar-ulib>   CHECK     prims.fst
fstar-ulib> Unexpected error; please file a bug report, ideally with a minimized version of the source program that triggered the error.
fstar-ulib> Failure("Empty option")
fstar-ulib> make[1]: *** [Makefile.verify:68: .cache/prims.fst.checked] Error 1
fstar-ulib> make[1]: Leaving directory '/build/source/ulib'
fstar-ulib> make: *** [Makefile:10: all] Error 2
```

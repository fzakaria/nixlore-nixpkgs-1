From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: update nim1 v1.6.14 -> v1.6.18 and nim2 v2.0.0 -> v2.0.2
Date: Fri, 22 Dec 2023 23:37:05 +0000
Message-ID: <276161.c1868131094@nixpkgs.nixlore.dev>
In-Reply-To: <276161@nixpkgs.nixlore.dev>
References: <276161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276161#issuecomment-1868131094
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, current `fruzzy` doesn't work too
```
nix build nixpkgs#vimPlugins.fruzzy
error: builder for '/nix/store/z79mm4r2r263p93d4lhmbblcdw6ay6yj-vimplugin-fruzzy-2020-08-31.drv' failed with exit code 2;
       last 10 log lines:
       > cd rplugin/python3 && \
       >        nim c --nimcache:/build --path:/nix/store/yy74hg6i153fhclkm6cqjdn4656yhf6v-source --path:/nix/store/ih425sblhx035czn05934nk7nzfn2gp7-source --app:lib --out:fruzzy_mod.so -d:release -d:removelogger fruzzy_mod
       > Hint: used config file '/nix/store/a5si0w9cvghgln6h5iqyjblhc9sl78gm-x86_64-unknown-linux-gnu-nim-wrapper-2.0.0/etc/nim/nim.cfg' [Conf]
       > Hint: used config file '/nix/store/a5si0w9cvghgln6h5iqyjblhc9sl78gm-x86_64-unknown-linux-gnu-nim-wrapper-2.0.0/etc/nim/config.nims' [Conf]
       > Hint: used config file '/build/source/nim.cfg' [Conf]
       > ...................................................................................................................................
       > /nix/store/yy74hg6i153fhclkm6cqjdn4656yhf6v-source/nimpy.nim(223, 37) Error: type mismatch: got <string, PPyObject, typeof(nil)>
       > but expected one of:
       > proc (name: cstring, base: PPyObject, dict: PPyObject): PPyObject{.cdecl.}
       > make: *** [Makefile:26: build] Error 1
       For full logs, run 'nix log /nix/store/z79mm4r2r263p93d4lhmbblcdw6ay6yj-vimplugin-fruzzy-2020-08-31.drv'.
```

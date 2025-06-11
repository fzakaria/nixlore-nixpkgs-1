From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-instrument: build using GHC 9.4
Date: Wed, 11 Jun 2025 13:08:10 +0000
Message-ID: <413234.c2962640119@nixpkgs.nixlore.dev>
In-Reply-To: <413234@nixpkgs.nixlore.dev>
References: <413234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413234#issuecomment-2962640119
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs review fails for me with:

```
       > sed: can't read node_modules/elmi-to-json/package.json: No such file or directory
       For full logs, run:
         nix log /nix/store/gk2n0fpqy8410siw4njh8iqjhlayxj3i-elm-verify-examples-6.0.3.drv
error: 1 dependencies of derivation '/nix/store/lkf8d6rbl8zd9d2i3p6f9m47b1q18mbb-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/413234
--------- Report for 'x86_64-linux' ---------
1 package failed to build:
elmPackages.elm-verify-examples
```

I'm not sure if this is regression caused by this or not (yet).

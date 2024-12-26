From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cuda-modules: fix `sort` predicate stability
Date: Thu, 26 Dec 2024 22:59:02 +0000
Message-ID: <368366.c2563153434@nixpkgs.nixlore.dev>
In-Reply-To: <368366@nixpkgs.nixlore.dev>
References: <368366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368366#issuecomment-2563153434
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be good, but off the top of my head I can't immediately tell why Ofborg failed with

```
       error: attribute 'lib' missing

       at /ofborg/checkout/2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/development/python-modules/torch/default.nix:369:30:

          368|       export CUDNN_INCLUDE_DIR=${lib.getLib cudnn}/include
          369|       export CUDNN_LIB_DIR=${cudnn.lib}/lib
```

...a riddle for the next morning

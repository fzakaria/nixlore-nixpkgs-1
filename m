From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dprint: 0.47.2 -> 0.47.6 and add version test
Date: Mon, 11 Nov 2024 08:05:15 +0000
Message-ID: <354977.c2467478894@nixpkgs.nixlore.dev>
In-Reply-To: <354977@nixpkgs.nixlore.dev>
References: <354977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354977#issuecomment-2467478894
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like failing `ofborg-eval-nixpkgs-unstable-jobset`

https://gist.github.com/GrahamcOfBorg/47d343faf4690ab241b31f45b698541b

```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'nixpkgs-24.11pre999999.8b3dd85'
         whose name attribute is located at /ofborg/checkout/2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/pkgs/stdenv/generic/make-derivation.nix:336:7

       error: opening file '/nix/store/mbgfn8vj32cf9f5j5ndjbgq2azs308mz-prettyprinter-1.7.1.drv': No such file or directory
```

Hmm... which action should I take?

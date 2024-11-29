From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts: Use `lib.packagesFromDirectoryRecursive`
Date: Fri, 29 Nov 2024 13:53:13 +0000
Message-ID: <359866.c2507865231@nixpkgs.nixlore.dev>
In-Reply-To: <359866@nixpkgs.nixlore.dev>
References: <359866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359866#issuecomment-2507865231
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg eval failed for darwin: <https://gist.github.com/GrahamcOfBorg/ccea7baaa5d75cad41a17cd1f1b30fa0#file-ofborg-eval-darwin-L516>
```
… while evaluating derivation 'opus-1.5.2.tar.gz'
         whose name attribute is located at /ofborg/checkout/3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/pkgs/stdenv/generic/make-derivation.nix:336:7

       error: cannot connect to socket at '/nix/var/nix/gc-socket/socket': No such file or directory
```
no idea what that's about

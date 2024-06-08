From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Sat, 08 Jun 2024 17:31:02 +0000
Message-ID: <315409.c2156113721@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2156113721
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to build this:



```

source> remote: Compressing objects: 100% (241/241), done.
source> remote: Total 718 (delta 566), reused 548 (delta 470), pack-reused 0
source> Receiving objects: 100% (718/718), 272.71 KiB | 4.20 MiB/s, done.
source> Resolving deltas: 100% (566/566), completed with 370 local objects.
source> From https://github.com/jcelerier/vst3_public_sdk
source>  * branch            a0e728e942103b01e3c894b9f7bb1c64f0686f24 -> FETCH_HEAD
source> Submodule path '3rdparty/vst3/public.sdk': checked out 'a0e728e942103b01e3c894b9f7bb1c64f0686f24'
source> Submodule path '3rdparty/zipdownloader': checked out '57d4394ec4fcaa3995670abd0aa94e36b69dcc60'
source> remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0
source> remote: Enumerating objects: 5, done.
source> remote: Counting objects: 100% (5/5), done.
source> remote: Compressing objects: 100% (3/3), done.
source> remote: Total 3 (delta 2), reused 1 (delta 0), pack-reused 0
source> Unpacking objects: 100% (3/3), 395 bytes | 395.00 KiB/s, done.
source> From https://github.com/Velron/doxygen-bootstrapped
source>  * branch            4bfd385c1a5c1ae163f445ed1c84062d25b73147 -> FETCH_HEAD
source> Submodule path 'docs/Doxygen/doxygen-bootstrapped': checked out '4bfd385c1a5c1ae163f445ed1c84062d25b73147'
source> removing `.git'...
error: build of '/nix/store/lrb7zh3gm49rjv9n5yzd0f9n4h8maqzb-source.drv' on 'ssh://nixBuild@builder' failed: hash mismatch in fixed-output derivation '/nix/store/lrb7zh3gm49rjv9n5yzd0f9n4h8maqzb-source.drv':
         specified: sha256-j/4zAFDJi9LX8hs625TlcP/BJEZWFd1LHsAy/k/yXEs=
            got:    sha256-xmPHEACIay98p5YgZyAi7NQm9vaNZwOtyZsyZWyQsJA=
            
            ```

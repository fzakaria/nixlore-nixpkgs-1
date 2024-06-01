From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.12.2 -> 20.14.0
Date: Sat, 01 Jun 2024 01:57:10 +0000
Message-ID: <316258.r2091922750@nixpkgs.nixlore.dev>
In-Reply-To: <316258@nixpkgs.nixlore.dev>
References: <316258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316258#pullrequestreview-2091922750
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the first patch in `patches` needs to be removed:

```
Running phase: unpackPhase
unpacking source archive /nix/store/ln46y8z8pw2ldbkj58kvly1rhppcrmng-node-v20.14.0.tar.xz
source root is node-v20.14.0
setting SOURCE_DATE_EPOCH to timestamp 1716872278 of file node-v20.14.0/vcbuild.bat
Running phase: patchPhase
applying patch /nix/store/cg9pf70w99aa7nbwm08kwchplb6rqshc-revert-arm64-pointer-auth.patch
patching file configure.py
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file configure.py.rej
```

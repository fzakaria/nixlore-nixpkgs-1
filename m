From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel_7: 7.4.0 -> 7.4.1
Date: Thu, 14 Nov 2024 00:00:37 +0000
Message-ID: <355723.c2475067278@nixpkgs.nixlore.dev>
In-Reply-To: <355723@nixpkgs.nixlore.dev>
References: <355723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355723#issuecomment-2475067278
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build fails at patchPhase.
```
bazel> Running phase: unpackPhase
bazel> unpacking source archive /nix/store/9dh7hw9x3jw35s0xjb2zinlkh3ckr0yw-bazel-7.4.1-dist.zip
...
bazel> applying patch /nix/store/9857sd4kzzpl1xcx81hwh98ldma58ya3-nix-hacks.patch
...
bazel> patching file src/main/java/com/google/devtools/build/lib/rules/repository/RepositoryDelegatorFunction.java
bazel> Hunk #1 FAILED at 178.
bazel> Hunk #2 succeeded at 634 (offset 24 lines).
bazel> 1 out of 2 hunks FAILED -- saving rejects to file src/main/java/com/google/devtools/build/lib/rules/repository/RepositoryDelegatorFunction.java.rej
```

based on nixos-unstable-small 18979df9f0be9d69f0e4d35059914c1a868c79b8

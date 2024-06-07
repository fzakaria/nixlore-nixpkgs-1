From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dub: 1.33.0 -> 1.38.0
Date: Fri, 07 Jun 2024 01:16:25 +0000
Message-ID: <293624.c2153684163@nixpkgs.nixlore.dev>
In-Reply-To: <293624@nixpkgs.nixlore.dev>
References: <293624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293624#issuecomment-2153684163
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interestingly different error

```
Using pre-existing version file. To force a rebuild, provide an explicit version (first argument) or remove: /build/source/./source/dub/version_.d
Building dub using /nix/store/34s81krabna0fm7wxxab6fgqfhg2ydmh-ldc-1.36.0/bin/ldmd2 (dflags: ["-g", "-O", "-w"]), this may take a while...
Command `["/nix/store/34s81krabna0fm7wxxab6fgqfhg2ydmh-ldc-1.36.0/bin/ldmd2", "-of/build/source/./bin/dub", "-I/build/source/./source", "-version=DubUseCurl", "-version=DubApplication", "-g", "-O", "-w", "@build-files.txt"]` failed, outp>

Error: /build/build-b04b81 failed with status: 1
```

no need to chase this for me, if it works for you that enough, i assume you tried on real aarch64 machine

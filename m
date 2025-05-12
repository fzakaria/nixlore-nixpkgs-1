From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netron: 8.1.8 -> 8.3.3
Date: Mon, 12 May 2025 15:19:21 +0000
Message-ID: <406371.c2872995989@nixpkgs.nixlore.dev>
In-Reply-To: <406371@nixpkgs.nixlore.dev>
References: <406371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406371#issuecomment-2872995989
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build for me (x86_64-linux):

```
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/fpappszsjrg7jgqrm9m0s15fcmp98h26-source
       > source root is source
       > Running phase: patchPhase
       > Executing npmConfigHook
       > Configuring npm
       > Validating consistency between /build/source/package-lock.json and /nix/store/zb98wq2zdj438mhaqrckr9vjq8r1xdac-netron-8.3.3-npm-deps/package-lock.json
       > Fixing lockfile
       > Setting npm_config_cache to /nix/store/zb98wq2zdj438mhaqrckr9vjq8r1xdac-netron-8.3.3-npm-deps
       > Installing dependencies
       >
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
       >
       For full logs, run 'nix log /nix/store/k073bcrng4yfydkdwgrzzkalispvw3aa-netron-8.3.3.drv'.
```

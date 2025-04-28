From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] froide: 0-unstable-2024-11-12 -> 0-unstable-2025-04-25
Date: Mon, 28 Apr 2025 05:53:59 +0000
Message-ID: <402061.c2834053864@nixpkgs.nixlore.dev>
In-Reply-To: <402061@nixpkgs.nixlore.dev>
References: <402061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402061#issuecomment-2834053864
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build froide with `pkgsCross.riscv64.froide` I get this error

```
froide-govplan> Executing pythonRemoveTestsDir
froide-govplan> Finished executing pythonRemoveTestsDir
froide-govplan> Running phase: pythonRemoveBinBytecodePhase
error: output '/nix/store/xyx710lkfx57831lwg4c49aiwsydfq2i-froide-govplan-0-unstable-2025-01-27-riscv64-unknown-linux-gnu' is not allowed to refer to the following paths:
         /nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9
```

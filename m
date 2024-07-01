From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Mon, 01 Jul 2024 14:27:33 +0000
Message-ID: <262124.c2200313222@nixpkgs.nixlore.dev>
In-Reply-To: <262124@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#issuecomment-2200313222
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Cannot nix-instantiate `nodejs.passthru.tests' because:
error: attribute 'tests' in selection path 'nodejs.passthru.tests' not found
Cannot nix-instantiate `nodejs_18.passthru.tests' because:
error: attribute 'tests' in selection path 'nodejs_18.passthru.tests' not found
Cannot nix-instantiate `nodejs_22.passthru.tests' because:
error: attribute 'tests' in selection path 'nodejs_22.passthru.tests' not found
…
error: building of '/nix/store/dhxc43mgbqc2dbqmhx16dw5crgmxl4w4-llvm-16.0.6.drv^dev' from .drv file timed out after 3600 seconds
```

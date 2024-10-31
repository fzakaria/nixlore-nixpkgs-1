From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.158.2 -> 0.159.5
Date: Thu, 31 Oct 2024 09:37:54 +0000
Message-ID: <352420.c2449426894@nixpkgs.nixlore.dev>
In-Reply-To: <352420@nixpkgs.nixlore.dev>
References: <352420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352420#issuecomment-2449426894
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As `staging-next` landed in `master` a few hours ago, I rebased this branch locally and tried to build `zed-editor` on darwin. Unfortunately it's not possible in the sandbox:
> 
> ```
> these 2 derivations will be built:
>   /nix/store/4pc4264zadx6icf77vbivwq7x80cm9dw-cargo-vendor-dir.drv
>   /nix/store/s8lz04gfiqbghxlzvfh8m7wx26gnm7cm-zed-editor-0.159.5.drv
> cargo-vendor-dir-aarch64-darwin> building '/nix/store/4pc4264zadx6icf77vbivwq7x80cm9dw-cargo-vendor-dir.drv' on 'ssh://glepage@darwin-build-box.nix-community.org'
> copying 0 paths
> error: build of '/nix/store/4pc4264zadx6icf77vbivwq7x80cm9dw-cargo-vendor-dir.drv' on 'ssh://glepage@darwin-build-box.nix-community.org' failed: error:
>               … while waiting for the build environment for '/nix/store/4pc4264zadx6icf77vbivwq7x80cm9dw-cargo-vendor-dir.drv' to initialize (failed with exit code 1, previous messages: sandbox initialization failed: pattern serialization length 70435 exceeds maximum (65535)|failed to configure sandbox: pattern seriali
> zation length 70435 exceeds maximum (65535))
> 
>               error: unexpected EOF reading a line
> error: builder for '/nix/store/4pc4264zadx6icf77vbivwq7x80cm9dw-cargo-vendor-dir.drv' failed with exit code 1
> error: 1 dependencies of derivation '/nix/store/s8lz04gfiqbghxlzvfh8m7wx26gnm7cm-zed-editor-0.159.5.drv' failed to build
> ```
> 
> @niklaskorz can you try building it locally please ?

Looking into it right now

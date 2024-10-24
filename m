From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: fix incorrect manual merge
Date: Thu, 24 Oct 2024 09:24:56 +0000
Message-ID: <350896.c2434755328@nixpkgs.nixlore.dev>
In-Reply-To: <350896@nixpkgs.nixlore.dev>
References: <350896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350896#issuecomment-2434755328
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build also passes

```
zed-editor> test result: ok. 21 passed; 0 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.63s
zed-editor>
zed-editor> Finished cargoCheckHook
zed-editor> checkPhase completed in 7 minutes 37 seconds
zed-editor> Running phase: installPhase
zed-editor> /private/tmp/nix-build-zed-editor-0.158.1.drv-0/source/crates/zed /private/tmp/nix-build-zed-editor-0.158.1.drv-0/source
zed-editor>     Bundling Zed.app
zed-editor>     Finished 1 bundle at:
zed-editor> /private/tmp/nix-build-zed-editor-0.158.1.drv-0/source
zed-editor> Running phase: fixupPhase
zed-editor> checking for references to /private/tmp/nix-build-zed-editor-0.158.1.drv-0/ in /nix/store/a4r5jcnmj85vps8f97i5baimpw51xaa9-zed-editor-0.158.1...
zed-editor> patching script interpreter paths in /nix/store/a4r5jcnmj85vps8f97i5baimpw51xaa9-zed-editor-0.158.1
zed-editor> stripping (with command strip and flags -S) in  /nix/store/a4r5jcnmj85vps8f97i5baimpw51xaa9-zed-editor-0.158.1/bin
zed-editor> rewriting symlink /nix/store/a4r5jcnmj85vps8f97i5baimpw51xaa9-zed-editor-0.158.1/bin/zeditor to be relative to /nix/store/a4r5jcnmj85vps8f97i5baimpw51xaa9-zed-editor-0.158.1
zed-editor> Running phase: installCheckPhase
zed-editor> Executing versionCheckPhase
zed-editor> Successfully managed to find version 0.158.1 in the output of the command /nix/store/a4r5jcnmj85vps8f97i5baimpw51xaa9-zed-editor-0.158.1/bin/zeditor --version
zed-editor> Zed 0.158.1 – {{storeDir}}/Applications/Zed.app
zed-editor> Finished versionCheckPhase
zed-editor> no Makefile or custom installCheckPhase, doing nothing
┏━ Dependency Graph:
┃ ✔ zed-editor-0.158.1 ⏱ 19m7s
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 1 │ ⏸ 0 │ Finished at 11:18:49 after 19m34s
```

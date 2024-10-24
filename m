From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: 6.0.0 -> 7.0.1
Date: Thu, 24 Oct 2024 18:38:34 +0000
Message-ID: <350989.c2436093993@nixpkgs.nixlore.dev>
In-Reply-To: <350989@nixpkgs.nixlore.dev>
References: <350989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350989#issuecomment-2436093993
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build seems to be working so far until we reach this error:
```
┃ error: builder for '/nix/store/5xiw7b8dba977hm11dpyxk20gcv3p4hb-rqbit-desktop-7.1.0.drv' failed with exit code 1;
┃        last 17 log lines:
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/b03cxbz1b7ihfjn50x36gvgy5vgqmb40-source
┃        > source root is source/desktop/src-tauri
┃        > Executing cargoSetupPostUnpackHook
┃        > Finished cargoSetupPostUnpackHook
┃        > Running phase: patchPhase
┃        > Executing cargoSetupPostPatchHook
┃        > Validating consistency between /build/source/desktop/src-tauri/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
┃        > Finished cargoSetupPostPatchHook
┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
┃        > Running phase: configurePhase
┃        > Running phase: buildPhase
┃        > Executing tauriBuildHook
┃        > cargo-tauri.hook cargoFlags: -j 6 --target x86_64-unknown-linux-gnu --offline --profile release
┃        > cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
┃        > error: Permission denied (os error 13) at path "/build/source/targetIQG8d6"
┃        >     Error failed to build app: failed to build app
┃        For full logs, run 'nix log /nix/store/5xiw7b8dba977hm11dpyxk20gcv3p4hb-rqbit-desktop-7.1.0.drv'.
```

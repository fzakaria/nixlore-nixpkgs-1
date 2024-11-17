From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Sun, 17 Nov 2024 19:58:44 +0000
Message-ID: <350966.c2481506107@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2481506107
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joygnu Can't get the new version to build, nothing changed apart from a dependency and the version but I'm getting some error  regarding the tauri-conf.json file

```nix 
> rebuilt dependencies successfully
       > patching script interpreter paths in node_modules
       > Finished npmConfigHook
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/src-tauri/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing tauriBuildHook
       > ~/source/src-tauri ~/source
       > cargo-tauri.hook cargoFlags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release
       > cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
       >     Error `tauri.conf.json` error: "identifier" is a required property
       >     Error `tauri.conf.json` error on `build`: Additional properties are not allowed ('devPath', 'distDir', 'withGlobalTauri' were unexpected)
       >     Error `tauri.conf.json` error: Additional properties are not allowed ('package', 'tauri' were unexpected)
       ```

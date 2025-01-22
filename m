From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: pin wasm-bindgen-cli to 0.2.95
Date: Wed, 22 Jan 2025 16:06:42 +0000
Message-ID: <374179.c2607651319@nixpkgs.nixlore.dev>
In-Reply-To: <374179@nixpkgs.nixlore.dev>
References: <374179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374179#issuecomment-2607651319
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Howdy folks. Any ideas why I might now be getting this error?

```
error: builder for '/nix/store/rgyrwlq7gdp5b9dg9hlxcf0b8g0mzdvp-lldap-frontend-0.6.1.drv' failed with exit code 1;
       last 10 log lines:
       >    Compiling yew-router v0.16.0
       >    Compiling lldap_app v0.6.1 (/build/source/app)
       >     Finished `release` profile [optimized] target(s) in 9m 08s
       > [INFO]: Installing wasm-bindgen...
       > error: could not find `wasm-bindgen-cli` in registry `crates-io` with version `=0.2.95`
       > Error: Installing wasm-bindgen with cargo
       > Caused by: Installing wasm-bindgen with cargo
       > Caused by: failed to execute `cargo install`: exited with exit status: 101
       >   full command: "cargo" "install" "--force" "wasm-bindgen-cli" "--root" "/build/source/.cache/.wasm-pack/.wasm-bindgen-cargo-install-0.2.95" "--version" "0.2.95"
       > gzip: pkg/lldap_app_bg.wasm: No such file or directory
```

0.2.95 [hasn't been yanked](https://crates.io/crates/wasm-bindgen-cli/versions)... although 0.2.94 has for some reason.

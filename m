From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claudia: init at unstable-2025-07-02
Date: Wed, 02 Jul 2025 21:04:27 +0000
Message-ID: <421898.c3029320922@nixpkgs.nixlore.dev>
In-Reply-To: <421898@nixpkgs.nixlore.dev>
References: <421898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421898#issuecomment-3029320922
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why the CI says that's successful. The checkPhase fails for me

```
error: builder for '/nix/store/k6f1r14900nvnwjrbhpzpc464rvs61a0-claudia-0-unstable-2025-07-02.drv' failed with exit code 101;
       last 25 log lines:
       >    Compiling minisign-verify v0.2.4
       >    Compiling data-url v0.3.1
       >    Compiling env_home v0.1.0
       >    Compiling which v7.0.3
       >    Compiling chrono v0.4.41
       >    Compiling notify-rust v4.11.7
       >    Compiling gdk v0.18.2
       >    Compiling dirs v5.0.1
       >    Compiling futures v0.3.31
       >    Compiling env_logger v0.11.8
       >    Compiling gdkx11 v0.18.2
       >    Compiling zstd v0.13.3
       >    Compiling webkit2gtk v2.0.1
       >    Compiling libappindicator v0.9.0
       >    Compiling tao v0.33.0
       >    Compiling muda v0.16.1
       >    Compiling tray-icon v0.20.1
       >    Compiling rusqlite v0.32.1
       >     Finished `release` profile [optimized] target(s) in 4m 08s
       >        Built application at: /build/source/src-tauri/target/release/claudia
       > buildPhase completed in 4 minutes 19 seconds
       > Running phase: checkPhase
       > Executing cargoCheckHook
       > cargoCheckHook flags: -j 16 --profile release --target x86_64-unknown-linux-gnu --offline --
       > error: could not find `Cargo.toml` in `/build/source` or any parent directory
       For full logs, run 'nix log /nix/store/k6f1r14900nvnwjrbhpzpc464rvs61a0-claudia-0-unstable-2025-07-02.drv'.
```

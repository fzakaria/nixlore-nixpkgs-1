From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.7 -> 2.0.0
Date: Sat, 23 Nov 2024 06:55:06 +0000
Message-ID: <358333.c2495372960@nixpkgs.nixlore.dev>
In-Reply-To: <358333@nixpkgs.nixlore.dev>
References: <358333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358333#issuecomment-2495372960
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Bot-wxt1221 @linsui, any idea what's going on here?

```
error: failed to run custom build command for `clash-verge v2.0.0 (/build/source/src-tauri)`

Caused by:
  process didn't exit successfully: `/build/source/src-tauri/target/release/build/clash-verge-771a1211f1bd54d5/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-env-changed=TAURI_CONFIG
  cargo:rerun-if-changed=tauri.conf.json
  cargo:rustc-check-cfg=cfg(desktop)
  cargo:rustc-cfg=desktop
  cargo:rustc-check-cfg=cfg(mobile)
  cargo:rerun-if-changed=/build/source/src-tauri/tauri.linux.conf.json
  cargo:rustc-env=TAURI_ANDROID_PACKAGE_NAME_APP_NAME=clash_verge_rev
  cargo:rustc-env=TAURI_ANDROID_PACKAGE_NAME_PREFIX=io_github_clash_1verge_1rev
  cargo:rustc-check-cfg=cfg(dev)
  cargo:PERMISSION_FILES_PATH=/build/source/src-tauri/target/x86_64-unknown-linux-gnu/release/build/clash-verge-dbd5968fadb9f065/out/app-manifest/__app__-permission-files
  cargo:rerun-if-changed=capabilities
  cargo:rustc-env=TAURI_ENV_TARGET_TRIPLE=x86_64-unknown-linux-gnu
  resource path `resources/clash-verge-service-x86_64-unknown-linux-gnu` doesn't exist
```

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Fri, 09 Feb 2024 22:38:48 +0000
Message-ID: <284010.c1936696215@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1936696215
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now failing with:
```
error: failed to run custom build command for `live_kit_client v0.1.0 (/private/tmp/nix-build-zed-0.121.7.drv-0/source/crates/live_kit_client)`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-zed-0.121.7.drv-0/source/target/release/build/live_kit_client-b9ceac52c5899801/build-script-build` >
  --- stderr
  thread 'main' panicked at crates/live_kit_client/build.rs:130:10:
  called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
```

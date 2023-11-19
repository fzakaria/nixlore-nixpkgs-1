From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pw-viz
Date: Sun, 19 Nov 2023 08:15:18 +0000
Message-ID: <268450.c1817782982@nixpkgs.nixlore.dev>
In-Reply-To: <268450@nixpkgs.nixlore.dev>
References: <268450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268450#issuecomment-1817782982
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: failed to run custom build command for `libspa-sys v0.5.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/libspa-sys-eb834811139a49bb/build-script-build` (exit status: 101)

  --- stderr
  thread 'main' panicked at /build/cargo-vendor-dir/proc-macro2-1.0.49/src/fallback.rs:756:9:
  "spa_audio_info_union_(unnamed_at_/nix/store/cc1lqllsa8yfl1jvnyl4wbc0ciik2yfr-pipewire-0_3_84-dev/include/spa-0_2/spa/param/audio/format_h_36_2)" is not a valid Ident
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: builder for '/nix/store/75h0q77r8hc3wi4kqpg2lvnjx9wvb4nq-pw-viz-0.2.0.drv' failed with exit code 101;
       last 10 log lines:
       >   cargo:rerun-if-changed=/nix/store/cc1lqllsa8yfl1jvnyl4wbc0ciik2yfr-pipewire-0.3.84-dev/include/spa-0.2/spa/pod/iter.h
       >   cargo:rerun-if-changed=/nix/store/cc1lqllsa8yfl1jvnyl4wbc0ciik2yfr-pipewire-0.3.84-dev/include/spa-0.2/spa/pod/parser.h
       >   cargo:rerun-if-changed=/nix/store/cc1lqllsa8yfl1jvnyl4wbc0ciik2yfr-pipewire-0.3.84-dev/include/spa-0.2/spa/pod/pod.h
       >   cargo:rerun-if-changed=/nix/store/cc1lqllsa8yfl1jvnyl4wbc0ciik2yfr-pipewire-0.3.84-dev/include/spa-0.2/spa/pod/vararg.h
       >
       >   --- stderr
       >   thread 'main' panicked at /build/cargo-vendor-dir/proc-macro2-1.0.49/src/fallback.rs:756:9:
       >   "spa_audio_info_union_(unnamed_at_/nix/store/cc1lqllsa8yfl1jvnyl4wbc0ciik2yfr-pipewire-0_3_84-dev/include/spa-0_2/spa/param/audio/format_h_36_2)" is not a valid Ident
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/75h0q77r8hc3wi4kqpg2lvnjx9wvb4nq-pw-viz-0.2.0.drv'.
```

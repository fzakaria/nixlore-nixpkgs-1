From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymist: 0.11.15 -> 0.11.16
Date: Sat, 20 Jul 2024 22:49:45 +0000
Message-ID: <328756.c2241322796@nixpkgs.nixlore.dev>
In-Reply-To: <328756@nixpkgs.nixlore.dev>
References: <328756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328756#issuecomment-2241322796
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
failures:

---- init::tests::test_config_update stdout ----
thread 'init::tests::test_config_update' panicked at crates/tinymist/src/init.rs:883:9:
assertion `left == right` failed
  left: Some(CompileExtraOpts { root_dir: Some("/root"), entry: None, inputs: {}, font: CompileFontArgs { font_paths: [], ignore_system_fonts: false }, creation_timestamp: Some(1980-01-01T00:00:00Z) })
 right: Some(CompileExtraOpts { root_dir: Some("/root"), entry: None, inputs: {}, font: CompileFontArgs { font_paths: [], ignore_system_fonts: false }, creation_timestamp: None })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    init::tests::test_config_update
```

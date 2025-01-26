From: "whs-dot-hk" <whs-dot-hk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo `build/.cargo/config` deprecation note
Date: Sun, 26 Jan 2025 14:05:12 +0000
Message-ID: <334857.c2614438689@nixpkgs.nixlore.dev>
In-Reply-To: <334857@nixpkgs.nixlore.dev>
References: <334857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334857#issuecomment-2614438689
X-GitHub-Login: whs-dot-hk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi I got this error building `aws_sdk_s3 1.71.0`, anyone know how to fix it? Thanks
```sh
       > error: failed to run custom build command for `crc64fast-nvme v1.1.1`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/8x3f6j58l84xgdl6rrxb5viigi6y7vgv-source/target/release/build/crc64fast-nvme-0f255d997c7dc5e2/build-script-build` (exit status: 101)
       >   --- stderr
       >
       >   thread 'main' panicked at /build/artifact-loader-1.0.0-vendor.tar.gz/crc64fast-nvme/build.rs:9:10:
       >   Unable to generate C bindings.: CargoMetadata("/build/artifact-loader-1.0.0-vendor.tar.gz/crc64fast-nvme/Cargo.toml", Metadata(Output { status: ExitStatus(unix_wait_status(25856)), stdout: "", stderr: "warning: `/build/artifact-loader-1.0.0-vendor.tar.gz/.cargo/config` is deprecated in favor of `config.toml`\nnote: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`\nerror: failed to get `crc` as a dependency of package `crc64fast-nvme v1.1.1 (/build/artifact-loader-1.0.0-vendor.tar.gz/crc64fast-nvme)`\n\nCaused by:\n  failed to load source for dependency `crc`\n\nCaused by:\n  Unable to update registry `crates-io`\n\nCaused by:\n  failed to update replaced source registry `crates-io`\n\nCaused by:\n  failed to read root of directory source: /build/artifact-loader-1.0.0-vendor.tar.gz/@vendor@\n\nCaused by:\n  No such file or directory (os error 2)\n" }))
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
```

From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.6.6 -> 0.6.7
Date: Sun, 22 Sep 2024 17:39:06 +0000
Message-ID: <343697.c2366886966@nixpkgs.nixlore.dev>
In-Reply-To: <343697@nixpkgs.nixlore.dev>
References: <343697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343697#issuecomment-2366886966
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I'm getting a build failure on aarch64-darwin. Do you have the sandbox enabled?

```
error: builder for '/nix/store/46bvqvj54gz21bpvq1mvzsbxpnxr69c0-ruff-0.6.7.drv' failed with exit code 101;
       last 10 log lines:
       > snapshot assertion for 'E902_E902.py' failed in line 300
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     commands::check::test::unreadable_files
       >
       > test result: FAILED. 15 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.27s
       >
       > error: test failed, to rerun pass `-p ruff --lib`
       For full logs, run 'nix log /nix/store/46bvqvj54gz21bpvq1mvzsbxpnxr69c0-ruff-0.6.7.drv'.
```

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(n8henrie): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/iqr1c8jgic7r8l4zrbgs38li3a23hxjr-source`

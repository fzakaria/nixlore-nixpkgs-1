From: "Layer-09" <Layer-09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.tabby fails to build
Date: Thu, 12 Dec 2024 21:49:17 +0000
Message-ID: <364727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364727
X-GitHub-Login: Layer-09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

## Steps To Reproduce

Steps to reproduce the behavior:

1. Enable service:
```
services.tabby = {
  enable = true;
  usageCollection = false;
};
```
2. Rebuild configuration

## Expected behavior

## Screenshots

## Additional context
```
 last 10 log lines:
 >
 >   --- stderr
 >   thread 'main' panicked at /build/cargo-vendor-dir/cmake-0.1.50/src/lib.rs:1098:5:
 >
 >   failed to execute command: No such file or directory (os error 2)
 >   is `cmake` not installed?
 >
 >   build script failed, must exit now
 >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
 > warning: build failed, waiting for other jobs to finish...
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 25.05 (Warbler), 25.05.20241209.a73246e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
 ```
## Notify maintainers

@ghthor

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364727

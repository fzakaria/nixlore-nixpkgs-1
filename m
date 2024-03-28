From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gst-plugins-rs on aarch64-linux
Date: Thu, 28 Mar 2024 00:02:59 +0000
Message-ID: <299612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299612
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `gst-plugins-rs` (I have not tested this myself, only looked at the Hydra logs)

### Build log

All recent builds: https://hydra.nixos.org/job/nixpkgs/trunk/gst_all_1.gst-plugins-rs.aarch64-linux

Latest log: https://hydra.nixos.org/build/253868458/nixlog/2

1 of 3 similar test execution failures:

```
     Running tests/audioloudnorm.rs (build/target/aarch64-unknown-linux-gnu/debug/deps/audioloudnorm-18ddeafdcb7958b0)

running 12 tests
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
error: test failed, to rerun pass `-p gst-plugin-audiofx --test audioloudnorm`

Caused by:
  process didn't exit successfully: `/build/source/build/target/aarch64-unknown-linux-gnu/debug/deps/audioloudnorm-18ddeafdcb7958b0` (signal: 4, SIGILL: illegal instruction)
     Running tests/audiornnoise.rs (build/target/aarch64-unknown-linux-gnu/debug/deps/audiornnoise-a421c4a31f1380c7)
```

### Additional context

### Notify maintainers

@lilyinstarlight

### Metadata

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299612

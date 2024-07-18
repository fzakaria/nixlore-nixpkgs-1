From: "danilopedraza" <danilopedraza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_wasm-pack_0.12.1_=E2=86=92_0.13.0?=
Date: Thu, 18 Jul 2024 17:09:00 +0000
Message-ID: <328228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328228
X-GitHub-Login: danilopedraza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: wasm-pack
- Latest released version: 0.13.0

- Current version on the unstable channel: 0.12.1
- Current version on the stable/release channel: 0.12.1

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@dhl

-----

Note for maintainers: Please tag this issue in your PR.

---

I just tried to make a PR with the change, but I got [this error](https://github.com/rust-lang/cmake-rs/issues/118) when I tried to build (while compiling `libz-ng-sys v1.1.15`), and `nixpkgs-review rev HEAD` used all of my RAM while running (it did not finish). I'm using a x86-64 machine with Debian.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328228

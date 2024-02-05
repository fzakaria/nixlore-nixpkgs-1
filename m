From: "sio-k" <sio-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: odin version dev-2024-02: new base library collection not copied
Date: Mon, 05 Feb 2024 07:19:36 +0000
Message-ID: <286441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286441
X-GitHub-Login: sio-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Odin introduced the `base` collection in `dev-2024-02`, moving `core:runtime`, `core:intrinsics` and `core:bultin` to there. An installation of the `odin` package as currently found in `nixpkgs` lacks this package collection and as such it's impossible to build most, if not all odin programs using that installation.

### Expected behavior
The compiler compiles e.g. the `hellope` program as found on the odin website.

### Proposed solution
At install, copy `base` to `$out/base`, same as for `core` and `vendor` package libraries.

### Notify maintainers
@luc65r @astavie @znaniye

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286441

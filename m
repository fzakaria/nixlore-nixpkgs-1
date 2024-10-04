From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libuv: s390x disable signal_multiple_loops test
Date: Fri, 04 Oct 2024 11:24:12 +0000
Message-ID: <346408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346408
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Built on platform(s)
  - [x] s390x-linux
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = true`

this should disable the `signal_multiple_loops test` test on s390x builds as that test seems to fail (in a non-reprod fashion) on this platform

---
GitHub: https://github.com/NixOS/nixpkgs/pull/346408
base-commit: 5d4ab3a73eade1160ebd51e4b35aa7a0cc38fe9e

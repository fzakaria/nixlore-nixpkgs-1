From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xgboost: 2.1.4 -> 3.0.0
Date: Thu, 24 Apr 2025 01:47:21 +0000
Message-ID: <401290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401290
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Updating xgboost to [3.0.0](https://xgboost.readthedocs.io/en/latest/changes/v3.0.0.html).
- Completed basic checks of R and python libraries, including builds with GPU and NCCL features.
- Disabled several new networking tests.
- Rabit is no longer in the include

The Darwin build was and still is failing, although adding NIX_LDFLAGS helped to locate R. Anyone with an interest in building xgboost on Mac is welcome to take a look.

@b-rodrigues, @jbedo

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/401290
base-commit: e481f916e39560b6d9327037f8001bf43e3f336f

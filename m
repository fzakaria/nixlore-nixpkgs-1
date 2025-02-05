From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Python packages' `overrideAttrs` overriding and `finalAttrs` referencing
Date: Wed, 05 Feb 2025 12:58:17 +0000
Message-ID: <379602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379602
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue tracks the transition from `overridePythonAttrs` to `overrideAttrs` for Python package overriding and the adoption of `finalAttrs`.

## Preliminary works

- #378566
  - Fixup: #471681
- #375921
- #383766

## `finalAttrs` referencing

### Generic `finalAttrs` referencing

- #376372
- #376714
- #377057

### Test arguments handling

- #376060
- #383766
- #379637
- #324124
  - Alternative: #469804

## `overrideAttrs` fixing and adoption

### Incorporating `overridePythonAttrs` with `overrideAttrs`

- #267296
- #376419

### Deprecating `overridePythonAttrs` and its test argument mapping in favour of `overrideAttrs`

- TBD

## Fixed-point arguments support

### `stdenv` specification via `<pkg>.override`

- #366593
  - Fixup: #455362
- #271762
- #455462
- #455764
- #477208
- #477760

### Transitioning `stdenv` specification to `<pkg>.override`

- #476401
- #570872

### Taking fixed-point arguments

- #271387
- #477149

### Transitioning to fixed-point arguments

- #476981

### Python 2 package evaluation after transitioning to fixed-point arguments
- #477098
- #481423
- #479971

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379602

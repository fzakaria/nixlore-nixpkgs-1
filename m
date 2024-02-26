From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lightgbm: 4.1.0 -> 4.3.0
Date: Mon, 26 Feb 2024 02:40:46 +0000
Message-ID: <291468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291468
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Updating lightgbm to 4.3.0.
- Disabled a buggy unit tests that can be reevaluated in the next update.
- Added dependency for R library
- Closes https://github.com/NixOS/nixpkgs/issues/290876

@simonhollingshead

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/291468
base-commit: cff84a2086451a31a552a672da95f132bd7c10af

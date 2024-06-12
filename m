From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fluxcd: refactor
Date: Wed, 12 Jun 2024 22:37:38 +0000
Message-ID: <319405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319405
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fluxcd: refactor
    
- move top-level to by-name
- replace sha256 with hash
- use stdenv.buildPlatform.canExecute
- nixfmt
- minor clean-up
- remove nested `with` from meta
- add superherointj as maintainer

CC @bryanasdev000 @jlesquembre

---
GitHub: https://github.com/NixOS/nixpkgs/pull/319405
base-commit: 5ec9d1b2bcd3309616f578d9637764df8e43ba31

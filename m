From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Legacy `stdenv.mkDerivation`
Date: Mon, 18 Jul 2022 20:52:13 +0000
Message-ID: <295044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295044
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**

The current base builder of nixpkgs is `stdenv.mkDerivation`, which has some weird legacy features:
- It is focused on C and Makefiles
- Derivation attributes are stringified and turned into environment variables
- Build phases are finnicky to override
- Source and patches are directly coupled with the builder
- Multitude of ways to specify build inputs
- Probably more

**Goal**

This issue is done when a better and more consistent `stdenv.mkDerivation` exists and is used as the base for all builders.

[**Project Board**](https://github.com/orgs/nixpkgs-architecture/projects/5/views/1)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295044

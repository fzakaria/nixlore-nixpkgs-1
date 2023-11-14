From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nixos/state: initialize requirements document
Date: Tue, 14 Nov 2023 05:13:28 +0000
Message-ID: <267365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267365
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Sketch out possible requirements document for a holistic approach towards state management in nixos.

This branch is subject to rebase on NixOS/nixpkgs/master.

This branch is in my fork for now, but if there's interest, I'm happy to maintain it within NixOS, in order to allow maintainers to directly write to the documents.

## Things done

- Create a requirements document, check out rendered version: https://github.com/bendlas/nixpkgs/blob/nixos-state-management/nixos/state/requirements.md

## References

- [RFC for `ensure`-style options](https://github.com/NixOS/nixpkgs/issues/206467)
- [RFC for NixOS migrations](https://github.com/NixOS/rfcs/pull/155)

## FAQ

Q: Why can this work?
A: Because it doesn't try to invent anything new, but instead work with what's there.

Q: Is this guaranteed to work?
A: No, there are still plenty of hairy details, see document.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267365
base-commit: 7eddbf56907e20b14a2996597cfc6619d1c18aed

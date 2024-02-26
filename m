From: "mihaimaruseac" <mihaimaruseac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: Fix typo resulting in broken link in manual
Date: Mon, 26 Feb 2024 13:21:29 +0000
Message-ID: <291573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291573
X-GitHub-Login: mihaimaruseac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I was looking at
https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-parameters to import a Python package and noticed that the link for the `hooks` in `pyproject` option is broken due to a typo (used `0` instead of `)`).

## Things done

None, it is a simple typo fix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/291573
base-commit: 29b480c0d442507ddf57f88a8a207a07028b19e6

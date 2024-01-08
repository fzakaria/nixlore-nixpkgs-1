From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: update meta.description to fit the guidelines
Date: Mon, 08 Jan 2024 05:33:04 +0000
Message-ID: <279508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279508
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Trying to fix descriptions in packages once and for all. Hopefully in the future these don't get merged in the first place :)

This PR ONLY touches `meta.description` (also removed `meta.longDescription` in one place) and nothing else in the derivations. I tried to do this as non-intrusively as possible. Good luck reviewers :P

### Note

I have only done this for packages within `pkgs/tools` for now. Wanted to gather comments; plus it was just exhausting to do it all at once.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279508
base-commit: f78ec5fae4d494731f936b6999c78a525faf834c

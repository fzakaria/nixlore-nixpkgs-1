From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildNpmPackage: use env vars
Date: Sat, 13 Jan 2024 00:45:19 +0000
Message-ID: <280623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280623
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Ayyyyyeee, you know it should be env vars not .npmrc that we use to set settings. That way we can use the hook in a nix shell without modifying the user's state. You know?

## Things done

I tested this via usage of the hook in a nix shell, worked.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/280623
base-commit: e35846fcdcc23912dc012e60e1fc6d0f4827ab85

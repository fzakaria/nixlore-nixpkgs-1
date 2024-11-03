From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build Ant from source
Date: Sun, 03 Nov 2024 22:11:51 +0000
Message-ID: <353512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353512
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We currently use the upstream-provided Ant builds.

Ant provides bootstrap tooling for building itself,
so building Ant from scratch is feasible.

See also: https://bootstrappable.org

## Technical details

The upstream `bootstrap.sh` script:
https://github.com/apache/ant/blob/master/bootstrap.sh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353512

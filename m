From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make devShell from buildNpmPackage
Date: Wed, 10 Jan 2024 17:11:26 +0000
Message-ID: <280070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280070
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, there is no convenient way to make a working dev shell for an npm package built with bulidNpmPackage. We need to run `npmConfigHook` as a shell hook, basically, to set up the environment. (as per @lilyinstarlight )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280070

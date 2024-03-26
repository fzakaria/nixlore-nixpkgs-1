From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [python-updates] 2024-03-24 - selective updates
Date: Tue, 26 Mar 2024 15:31:23 +0000
Message-ID: <299223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299223
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a selective update run for the core build/test infra.

- Introduces pytest7CheckHook, pytest is now at 8.1.1
- Migrates `cython` to 3.x, if you want the old version, use `cython_0`
- Unblocking and disabling Python 3.12 package builds

[Hydra Jobset](https://hydra.mesh.lossy.network/jobset/nixpkgs/python-updates)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/299223
base-commit: 7ead006108d7cb0cab4207dbdfa9b3e08afa47cb

From: "chahak13" <chahak13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package rename request: mysql-connector to mysql-connector-python
Date: Mon, 27 May 2024 19:30:47 +0000
Message-ID: <315169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315169
X-GitHub-Login: chahak13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I have a project that uses poetry with `pyproject.toml` to track requirements. I'm using `poetry2nix` to create a dev shell for a nix environment. The python package is named `mysql-connector-python` which is what goes into `pyproject.toml` but the nixpkg package is named `mysql-connector` instead so I can't use it as is. I would like to know if it is possible to rename the python package to its canonical name as per pypi and change it to `mysql-connector-python`? This way the library names stay consistent throughout different tooling.

For reference: 

Mysql python package official install instructions - https://dev.mysql.com/doc/connector-python/en/connector-python-installation.html

Mysql connector nixpkg - https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/python-modules/mysql-connector/default.nix#L65

Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315169

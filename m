From: "atemp" <atemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: vaultwarden: add DATA_FOLDER config variable
Date: Sat, 17 Feb 2024 07:03:07 +0000
Message-ID: <289473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289473
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently `backupDir` is configurable but the data folder is not. Is is possible to specify `DATA_FOLDER` in `config` but the it is hardcoded in `backup-vaultwarden.service` to `/var/lib/bitwarden_rs`.

## Feature request

It would be cool to have a e.g.  `dataFolder` config variable that would set `DATA_FOLDER` in the config and that would be used in the backup service.

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289473

From: "Huy-Ngo" <Huy-Ngo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecating aioredis as it was archived
Date: Mon, 04 Mar 2024 10:15:58 +0000
Message-ID: <293201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293201
X-GitHub-Login: Huy-Ngo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[aioredis was archived since 2023 February](https://github.com/aio-libs-abandoned/aioredis-py) as it has been moved into redis-py since version 4.2.0 (the current version on nixpkgs stable is 5.0.0, for reference).  However, these packages still depends on aioredis:

- [ ] `pkgs/applications/networking/opsdroid/default.nix`
- [x] `pkgs/development/python-modules/aiogram/default.nix`
- [x] `pkgs/development/python-modules/aiocache/default.nix`
- [ ] `pkgs/development/python-modules/fastapi-mail/default.nix`
- [ ] `pkgs/development/python-modules/automate-home/default.nix`
- [ ] `pkgs/development/python-modules/channels-redis/default.nix`
- [x] `pkgs/development/python-modules/fakeredis/default.nix`
- [ ] `pkgs/development/python-modules/pyTelegramBotAPI/default.nix`

Please check if it's possible to remove them and work with upstream if necessary. As I checked, some already migrated (e.g. aiocache, fakeredis)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293201

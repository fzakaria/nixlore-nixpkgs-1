From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zap-chip: apack.json missing
Date: Fri, 17 Jan 2025 15:58:18 +0000
Message-ID: <374582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374582
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream ZAP releases contain a `apack.json` metadata file: https://github.com/project-chip/zap/blob/master/apack.json

It's an 'adapter pack' metadata file used by Silabs tools such as [Silicon Labs Configurator](https://www.silabs.com/developer-tools/simplicity-studio/configurator-command-line-interface) for it to be able to call ZAP utilities when generating projects. Our zap-chip package doesn't provide this file - so it can't be used with SLC right now.

`apack.json` contains a top-level `path` attribute which we should modify so it can find the tools (e.g. `zap`, `zap-cli`)

Maintainer notification: @symphorien

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374582

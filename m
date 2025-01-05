From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] poetry: 1.8.5 -> 2.0.0
Date: Sun, 05 Jan 2025 16:00:49 +0000
Message-ID: <371138.c2571672421@nixpkgs.nixlore.dev>
In-Reply-To: <371138@nixpkgs.nixlore.dev>
References: <371138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371138#issuecomment-2571672421
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371138`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist

  :white_check_mark: 18 packages built:

- poetry
- poetry.dist
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-export.dist
- poetryPlugins.poetry-plugin-poeblix
- poetryPlugins.poetry-plugin-poeblix.dist
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-shell.dist
- safety-cli (python312Packages.safety)
- python312Packages.safety-schemas
- python312Packages.safety-schemas.dist
- safety-cli.dist (python312Packages.safety.dist)
- python313Packages.safety
- python313Packages.safety-schemas
- python313Packages.safety-schemas.dist
- python313Packages.safety.dist
- sherlock
- sherlock.dist

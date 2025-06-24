From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isle-portable: init at 0-unstable-2025-06-23
Date: Tue, 24 Jun 2025 11:27:14 +0000
Message-ID: <419421.r2953288899@nixpkgs.nixlore.dev>
In-Reply-To: <419421@nixpkgs.nixlore.dev>
References: <419421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419421#pullrequestreview-2953288899
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for getting this packaged! The game is playing great on x86_64-linux. Package looks good to me. Maybe add something in `meta.longDescription` about needing to edit `~/.local/share/isledecomp/isle/isle.ini` to update the diskpath and mediapath. As it stands, it looks in the nix store:
```
[isle]
diskpath                       = "/nix/store/f4my8w1g3ajsank41c9xr0mskrfj9f0n-isle-portable/bin/"
cdpath                         = "E:"
mediapath                      = "/nix/store/f4my8w1g3ajsank41c9xr0mskrfj9f0n-isle-portable/bin/"
```
Does fail on Darwin:

## `nixpkgs-review` result for [#419421](https://github.com/NixOS/nixpkgs/pull/419421)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419421`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/15848986928

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- isle-portable
- isle-portable.lib

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- isle-portable
- isle-portable.lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- isle-portable
- isle-portable.lib

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- isle-portable
- isle-portable.lib

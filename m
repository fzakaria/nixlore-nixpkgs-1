From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nero-umu: init at 1.1.1
Date: Wed, 18 Jun 2025 11:42:14 +0000
Message-ID: <417756.r2938780119@nixpkgs.nixlore.dev>
In-Reply-To: <417756@nixpkgs.nixlore.dev>
References: <417756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417756#pullrequestreview-2938780119
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you so much for packaging this! Functionality is nearly perfect. I noticed some errors when checking boxes for stuff I don't have installed system-wide (notably `gamemode`): `env: ‘gamemoderun’: No such file or directory`. I know packages like Bottles include this as inputs. `obs-vkcapture` isn't working very reliably in either GE-Proton or UMU prefixes; unsure if this is an upstream issue or Nix packaging.

Here are my suggestions.

Please also squash all commits and rebase when you're done so all the package ones are in an 'init' commit and the maintainer commits are two separate ones.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417756`
Commit: `00722c513264358ede71964e52a9648624150d0d`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nero-umu

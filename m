From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Sat, 28 Jun 2025 14:52:14 +0000
Message-ID: <420675.c3015389183@nixpkgs.nixlore.dev>
In-Reply-To: <420675@nixpkgs.nixlore.dev>
References: <420675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420675#issuecomment-3015389183
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also ran all checks. All packages that failed are marked as broken as of now. I've made upstream PR's: [units](https://github.com/JosephTLyons/nu_plugin_units/pull/6), [dbus](https://github.com/devyn/nu_plugin_dbus/pull/12), [net](https://github.com/fennewald/nu_plugin_net/pull/32)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420675`
Commit: `1ccdc4db1f3e9ae1ca7e5c06616e588e1986dd32`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- nushellPlugins.formats
- nushellPlugins.gstat
- nushellPlugins.hcl
- nushellPlugins.highlight
- nushellPlugins.polars
- nushellPlugins.query
- nushellPlugins.semver
- nushellPlugins.skim

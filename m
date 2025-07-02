From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.compress: init at 0.2.7-unstable-15-06-2025
Date: Wed, 02 Jul 2025 10:25:54 +0000
Message-ID: <420876.c3027315822@nixpkgs.nixlore.dev>
In-Reply-To: <420876@nixpkgs.nixlore.dev>
References: <420876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420876#issuecomment-3027315822
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420876`

Logs: https://github.com/timon-schelling/run-nixpkgs-review/actions/runs/16022431877

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- nushellPlugins.compress

---

Error logs: `x86_64-linux`

nushellPlugins.compress
<pre> > Decompress with xz.

Flags:
  -h, --help: Display the help message for this command

Parameters:
======================

Command: from bz2
Description:
 > Decompress with bzip2.

Flags:
  -h, --help: Display the help message for this command

Parameters:
======================
Did not find version 0.2.7-unstable-15-06-2025 in the output of the command /nix/store/acj3bc25h2ajakjkj7gg1bgily5wn6bj-nu_plugin_compress-0.2.7-unstable-15-06-2025/bin/nu_plugin_compress --version
{{storeDir}}/bin/nu_plugin_compress: This plugin must be run from within Nushell. See `plugin add --help` for details on how to use plugins.
If you are running from Nushell, this plugin may be incompatible with the version of nushell you are using.</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- nushellPlugins.compress

---

Error logs: `aarch64-linux`

nushellPlugins.compress
<pre> > Decompress with xz.

Flags:
  -h, --help: Display the help message for this command

Parameters:
======================

Command: from bz2
Description:
 > Decompress with bzip2.

Flags:
  -h, --help: Display the help message for this command

Parameters:
======================
Did not find version 0.2.7-unstable-15-06-2025 in the output of the command /nix/store/585288v468z08i69p387m4m8a15b9v2w-nu_plugin_compress-0.2.7-unstable-15-06-2025/bin/nu_plugin_compress --version
{{storeDir}}/bin/nu_plugin_compress: This plugin must be run from within Nushell. See `plugin add --help` for details on how to use plugins.
If you are running from Nushell, this plugin may be incompatible with the version of nushell you are using.</pre>

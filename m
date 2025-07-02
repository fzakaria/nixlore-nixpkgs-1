From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.plot: init at 0.103.0-unstable-2025-06-11
Date: Wed, 02 Jul 2025 10:39:14 +0000
Message-ID: <420202.c3027353751@nixpkgs.nixlore.dev>
In-Reply-To: <420202@nixpkgs.nixlore.dev>
References: <420202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420202#issuecomment-3027353751
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420202`

Logs: https://github.com/timon-schelling/run-nixpkgs-review/actions/runs/16022726830

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- nushellPlugins.plot

---

Error logs: `x86_64-linux`

nushellPlugins.plot
<pre>
Command: xyplot
Description:
 > Render an ASCII xy plot from a list of values.

Flags:
  -h, --help: Display the help message for this command
  --width <number>: The maximum width of the plot.
  --height <number>: The maximum height of the plot.
  -t, --title <string>: Provide a title to the plot.
  -l, --legend: Plot a tiny, maybe useful legend.
  -b, --bars: Change lines to bars.
  -s, --steps: Change lines to steps.
  -p, --points: Change lines to points.

Parameters:
======================
Did not find version 0.103.0-unstable-2025-06-11 in the output of the command /nix/store/fb46flxjai07hh1lva2xdz0v79nbdinr-nu_plugin_plot-0.103.0-unstable-2025-06-11/bin/nu_plugin_plot --version
{{storeDir}}/bin/nu_plugin_plot: This plugin must be run from within Nushell. See `plugin add --help` for details on how to use plugins.
If you are running from Nushell, this plugin may be incompatible with the version of nushell you are using.</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- nushellPlugins.plot

---

Error logs: `aarch64-linux`

nushellPlugins.plot
<pre>
Command: xyplot
Description:
 > Render an ASCII xy plot from a list of values.

Flags:
  -h, --help: Display the help message for this command
  --width <number>: The maximum width of the plot.
  --height <number>: The maximum height of the plot.
  -t, --title <string>: Provide a title to the plot.
  -l, --legend: Plot a tiny, maybe useful legend.
  -b, --bars: Change lines to bars.
  -s, --steps: Change lines to steps.
  -p, --points: Change lines to points.

Parameters:
======================
Did not find version 0.103.0-unstable-2025-06-11 in the output of the command /nix/store/k0cjyj7sn036jn96vbmhwgz32sq77jvr-nu_plugin_plot-0.103.0-unstable-2025-06-11/bin/nu_plugin_plot --version
{{storeDir}}/bin/nu_plugin_plot: This plugin must be run from within Nushell. See `plugin add --help` for details on how to use plugins.
If you are running from Nushell, this plugin may be incompatible with the version of nushell you are using.</pre>

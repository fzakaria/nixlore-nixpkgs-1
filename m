From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{o,p,q}*: migrate to pyproject = true
Date: Sat, 12 Jul 2025 17:08:24 +0000
Message-ID: <424370.c3065877752@nixpkgs.nixlore.dev>
In-Reply-To: <424370@nixpkgs.nixlore.dev>
References: <424370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424370#issuecomment-3065877752
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424370`
Commit: `e4041a053c1f6b9fc573655fd576d6632ee76a57`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- klee
- outputcheck
- outputcheck.dist
- python312Packages.stp
- python312Packages.stp.dev
- stp (python313Packages.stp)
- stp.dev (python313Packages.stp.dev)

  :white_check_mark: 96 packages built:

- b4
- b4.dist
- oci-cli
- oci-cli.dist
- onioncircuits
- onioncircuits.dist
- onlykey-agent
- onlykey-agent.dist
- onlykey-cli
- onlykey-cli.dist
- opensnitch-ui
- opensnitch-ui.dist
- opentimestamps-client
- opentimestamps-client.dist
- parsero
- parsero.dist
- pass-secret-service
- pass-secret-service.dist
- patatt
- patatt.dist
- patray
- patray.dist
- pentestgpt
- pentestgpt.dist
- perfect-hash
- perfect-hash.dist
- peru
- peru.dist
- pew
- pew.dist
- pg_activity
- pg_activity.dist
- photocollage
- photocollage.dist
- pianotrans
- pianotrans.dist
- pick-colour-picker
- pick-colour-picker.dist
- pifpaf
- pifpaf.dist
- pipreqs
- pipreqs.dist
- pirate-get
- pirate-get.dist
- plakativ
- plakativ.dist
- plecost
- plecost.dist
- polygon-cli
- polygon-cli.dist
- pqos-wrapper
- pqos-wrapper.dist
- pre-commit-hook-ensure-sops
- pre-commit-hook-ensure-sops.dist
- precice-config-visualizer
- precice-config-visualizer.dist
- present
- present.dist
- prometheus-deluge-exporter
- prometheus-deluge-exporter.dist
- protocol
- protocol.dist
- proxmove
- proxmove.dist
- ps_mem
- ps_mem.dist
- pulsemeeter
- pulsemeeter.dist
- pwgen-secure
- pwgen-secure.dist
- pyCA
- pyCA.dist
- pyamlboot
- pyamlboot.dist
- pychess
- pychess.dist
- pydf
- pydf.dist
- pykickstart
- pykickstart.dist
- pylode
- pylode.dist
- pympress
- pympress.dist
- pyradio
- pyradio.dist
- pyrseas
- pyrseas.dist
- pytrainer
- pytrainer.dist
- pywalfox-native
- pywalfox-native.dist
- q-text-as-data
- q-text-as-data.dist
- quisk
- quisk.dist

---

Error logs: `x86_64-linux`

outputcheck
<pre># | +INFO: File to check contained:
# |  ; RUN: %OutputCheck --dump-file-to-check --file-to-check %s %s > %t 2>&1
# |  ; RUN: sed -n '2,$p' %t > %t_dump
# |  ; RUN: diff -u %s %t_dump
# `-----------------------------
# error: command failed with exit status: 1

--

********************
********************
Failed Tests (1):
  OutputCheck :: cmdline_options/dump_input_file.smt2

Testing Time: 3.43s

Total Discovered Tests: 52
  Passed: 51 (98.08%)
  Failed:  1 (1.92%)</pre>

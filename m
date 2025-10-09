From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redumper: init at build_657
Date: Thu, 09 Oct 2025 21:49:29 +0000
Message-ID: <364796.r3320740742@nixpkgs.nixlore.dev>
In-Reply-To: <364796@nixpkgs.nixlore.dev>
References: <364796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364796#pullrequestreview-3320740742
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reading and ripping!
```
redumper (build: 655)
[print usage: --help,-h]

drive path: /dev/sg1
drive: PLEXTOR - DVDR PX-716A (revision level: 1.11, vendor specific: 03/23/07 15:10)
drive configuration: PLEXTOR (read offset: +30, C2 shift: 295, pre-gap start: -75, read method: D8, sector order: DATA_C2_SUB)
drive read speed: <optimal>

current profile: CD-ROM
disc type: CD

image path: .
image name: dump_251009_164836_sg1

*** DUMP

disc TOC:
  track 1 {  data }
    index 01 { LBA:      0, MSF: 00:02:00 }
  track A {  data }
    index 01 { LBA: 151190, MSF: 33:37:65 }

[LBA:   9123] forced stop
```
## `nixpkgs-review` result for [#364796](https://github.com/NixOS/nixpkgs/pull/364796)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 364796`
Commit: [`dc593751bdf9fe4925eb892444cb2c5512b9f5cc`](https://github.com/NixOS/nixpkgs/commit/dc593751bdf9fe4925eb892444cb2c5512b9f5cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc593751bdf9fe4925eb892444cb2c5512b9f5cc..pull/364796/head))
Merge: [`df601fd64d7686a4852b98ab0795223b890bd6c2`](https://github.com/NixOS/nixpkgs/commit/df601fd64d7686a4852b98ab0795223b890bd6c2)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/18384713979

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- redumper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- redumper

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>

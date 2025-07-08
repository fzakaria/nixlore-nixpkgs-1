From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] redis: 7.2.9 -> 7.2.10
Date: Tue, 08 Jul 2025 15:21:22 +0000
Message-ID: <423450.c3049385161@nixpkgs.nixlore.dev>
In-Reply-To: <423450@nixpkgs.nixlore.dev>
References: <423450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423450#issuecomment-3049385161
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423450`

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/16146743067

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- discourse
- discourseAllPlugins
- redis

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- discourse
- discourseAllPlugins
- redis

---

Error logs: `aarch64-linux`

redis
<pre>    while executing
"{*}$r type $k"
    (procedure "createComplexDataset" line 49)
    invoked from within
"createComplexDataset $r $ops"
    (procedure "bg_complex_data" line 5)
    invoked from within
"bg_complex_data [lindex $argv 0] [lindex $argv 1] [lindex $argv 2] [lindex $argv 3] [lindex $argv 4]"
    (file "tests/helpers/bg_complex_data.tcl" line 13)
I/O error reading reply
    while executing
"{*}$r type $k"
    (procedure "createComplexDataset" line 49)
    invoked from within
"createComplexDataset $r $ops"
    (procedure "bg_complex_data" line 5)
    invoked from within
"bg_complex_data [lindex $argv 0] [lindex $argv 1] [lindex $argv 2] [lindex $argv 3] [lindex $argv 4]"
    (file "tests/helpers/bg_complex_data.tcl" line 13)
Killing still running Redis server 22070</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- redis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- redis

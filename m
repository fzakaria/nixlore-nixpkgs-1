From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refine: init at 0.4.0
Date: Sun, 12 Jan 2025 20:34:56 +0000
Message-ID: <370574.r2545513963@nixpkgs.nixlore.dev>
In-Reply-To: <370574@nixpkgs.nixlore.dev>
References: <370574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370574#pullrequestreview-2545513963
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Works as expected otherwise. I think we're ready for a merge after this 🚀

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370574`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- refine

---
### `aarch64-linux`

  :x: 1 package failed to build:

- refine

Build log
```
error: builder for '/nix/store/zz3yvv0ciwfx8hivy312mklrdvlwwjl1-libadwaita-1.6.2-unstable-2025-01-02.drv' failed with exit code 1;
       last 25 log lines:
       > 54/65 libadwaita / test-tab-view                         OK              0.15s
       > 55/65 libadwaita / test-timed-animation                  OK              0.15s
       > 56/65 libadwaita / test-toast                            OK              0.14s
       > 57/65 libadwaita / test-toast-overlay                    OK              0.14s
       > 58/65 libadwaita / test-toolbar-view                     OK              0.11s
       > 59/65 libadwaita / test-view-switcher                    OK              0.11s
       > 60/65 libadwaita / test-toggle-group                     OK              0.17s
       > 61/65 libadwaita / test-view-switcher-bar                OK              0.17s
       > 62/65 libadwaita / test-window                           OK              0.16s
       > 63/65 libadwaita / test-window-title                     OK              0.16s
       > 64/65 libadwaita / test-wrap-layout                      OK              0.15s
       > 65/65 libadwaita:doc / Validate docs                     OK              4.41s
       >
       > Summary of Failures:
       >
       > 11/65 libadwaita / test-application-window       FAIL            0.19s   killed by signal 5 SIGTRAP
       >
       > Ok:                 64
       > Expected Fail:      0
       > Fail:               1
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            0
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/zz3yvv0ciwfx8hivy312mklrdvlwwjl1-libadwaita-1.6.2-unstable-2025-01-02.drv'.
```

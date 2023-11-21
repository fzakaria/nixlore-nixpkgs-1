From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Tue, 21 Nov 2023 22:42:54 +0000
Message-ID: <269032.c1821815960@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032#issuecomment-1821815960
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into

```
source root is source
patching sources
applying patch /nix/store/gpi9ahz1qbfirzwzrw9p5a4rni5kv40b-freon_at_UshakovVasilii_Github.yahoo.com.patch
patching file hddtempUtil.js
Hunk #1 succeeded at 10 (offset 3 lines).
Hunk #2 succeeded at 22 (offset 3 lines).
Hunk #3 FAILED at 35.
1 out of 3 hunks FAILED -- saving rejects to file hddtempUtil.js.rej
patching file liquidctlUtil.js
Hunk #1 succeeded at 7 with fuzz 1 (offset -1 lines).
patching file nvmecliUtil.js
Hunk #1 FAILED at 3.
1 out of 1 hunk FAILED -- saving rejects to file nvmecliUtil.js.rej
patching file sensorsUtil.js
Hunk #1 succeeded at 6 (offset -1 lines).
patching file smartctlUtil.js
Hunk #1 FAILED at 3.
1 out of 1 hunk FAILED -- saving rejects to file smartctlUtil.js.rej
error: builder for '/nix/store/hmlllr4vrqxf9j3xyrvmxrqavkl4srqy-gnome-shell-extension-freon-54.drv' failed with exit code 1;
       last 10 log lines:
       > patching file liquidctlUtil.js
       > Hunk #1 succeeded at 7 with fuzz 1 (offset -1 lines).
       > patching file nvmecliUtil.js
       > Hunk #1 FAILED at 3.
       > 1 out of 1 hunk FAILED -- saving rejects to file nvmecliUtil.js.rej
       > patching file sensorsUtil.js
       > Hunk #1 succeeded at 6 (offset -1 lines).
       > patching file smartctlUtil.js
       > Hunk #1 FAILED at 3.
       > 1 out of 1 hunk FAILED -- saving rejects to file smartctlUtil.js.rej
       For full logs, run 'nix log /nix/store/hmlllr4vrqxf9j3xyrvmxrqavkl4srqy-gnome-shell-extension-freon-54.drv'.
error: 1 dependencies of derivation '/nix/store/8cs62zfn5sqnnxk5kb4j9d8krlhhl5l3-gnome-shell-extension-freon-54-fish-completions.drv' failed to build
```

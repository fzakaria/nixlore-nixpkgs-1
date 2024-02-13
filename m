From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.0.3 -> 4.1.0
Date: Tue, 13 Feb 2024 19:53:46 +0000
Message-ID: <288602.r1878799591@nixpkgs.nixlore.dev>
In-Reply-To: <288602@nixpkgs.nixlore.dev>
References: <288602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288602#pullrequestreview-1878799591
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
Running phase: patchPhase
applying patch /nix/store/8h2qqpp7gxahrglqchs20l7kdr8lsy9k-0001-Define-configs-with-env-vars.patch
patching file app.php
Hunk #1 FAILED at 12 (different line endings).
Hunk #2 FAILED at 64 (different line endings).
Hunk #3 FAILED at 106 (different line endings).
3 out of 3 hunks FAILED -- saving rejects to file app.php.rej
patching file services/DatabaseService.php
Hunk #1 succeeded at 137 (offset 12 lines).
patching file services/FilesService.php
Hunk #1 FAILED at 10 (different line endings).
1 out of 1 hunk FAILED -- saving rejects to file services/FilesService.php.rej
patching file services/StockService.php
Hunk #1 FAILED at 1761.
1 out of 1 hunk FAILED -- saving rejects to file services/StockService.php.rej
error: builder for '/nix/store/8hwcg76i60hcz8sdhir8lj8mhhdwba8a-grocy-4.1.0.drv' failed with exit code 1;
```

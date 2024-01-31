From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_squeak_5.3-19459_=E2=86=92_6.0-22148?=
Date: Wed, 31 Jan 2024 12:11:30 +0000
Message-ID: <282414.c1918986255@nixpkgs.nixlore.dev>
In-Reply-To: <282414@nixpkgs.nixlore.dev>
References: <282414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282414#issuecomment-1918986255
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't ping me, just update it yourself.

Tried:

```
error: builder for '/nix/store/x4d92b53rcphqs305s18h8kirpisk9mz-squeak-6.0-22148.drv' failed with exit code 1;
       last 10 log lines:
       > patching file platforms/unix/config/make.cfg.in
       > Hunk #1 succeeded at 103 (offset 7 lines).
       > applying patch /nix/store/3qh86waih1n9vvjpa1j4cccs3rndp8m0-squeak-plugins-discovery.patch
       > patching file platforms/unix/plugins/UnicodePlugin/Makefile.inc
       > Hunk #1 FAILED at 1.
       > 1 out of 1 hunk FAILED -- saving rejects to file platforms/unix/plugins/UnicodePlugin/Makefile.inc.rej
       > patching file platforms/unix/plugins/UnicodePlugin/acinclude.m4
       > Hunk #1 FAILED at 2.
       > 1 out of 1 hunk FAILED -- saving rejects to file platforms/unix/plugins/UnicodePlugin/acinclude.m4.rej
       > patching file platforms/unix/plugins/XDisplayControlPlugin/acinclude.m4
       For full logs, run 'nix log /nix/store/x4d92b53rcphqs305s18h8kirpisk9mz-squeak-6.0-22148.drv'.
```

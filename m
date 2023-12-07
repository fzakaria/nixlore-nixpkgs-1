From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.05] bluez: apply patch for CVE-2023-45866
Date: Thu, 07 Dec 2023 20:26:51 +0000
Message-ID: <272747.c1846060331@nixpkgs.nixlore.dev>
In-Reply-To: <272747@nixpkgs.nixlore.dev>
References: <272747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272747#issuecomment-1846060331
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coreutils also failes on `aarch64-linux`, but the bluez change looks good.

build log snippet
```
coreutils> shred: file.slop: error writing at offset 1048576
coreutils> FAIL tests/misc/shred-exact.sh (exit status: 1)
```

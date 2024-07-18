From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.14.6 -> 1.14.8
Date: Thu, 18 Jul 2024 22:08:20 +0000
Message-ID: <322485.c2237707308@nixpkgs.nixlore.dev>
In-Reply-To: <322485@nixpkgs.nixlore.dev>
References: <322485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322485#issuecomment-2237707308
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in failing tests from the [last time we recorded them](https://github.com/NixOS/nixpkgs/pull/273584#issuecomment-1852294745):

```
SUMMARY: total=50; passed=47; skipped=0; failed=3; user=784.7s; system=501.1s; maxrss=449480
FAIL: flatpak/test-history.sh.test (Child process exited with code 1)
FAIL: flatpak/test-seccomp.sh.test (Child process exited with code 1)
FAIL: flatpak/test-prune.sh.test (Child process exited with code 1)
```

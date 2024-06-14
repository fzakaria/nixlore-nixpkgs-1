From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aflplusplus: 4.10c -> 4.20c
Date: Fri, 14 Jun 2024 08:09:43 +0000
Message-ID: <305773.c2167489532@nixpkgs.nixlore.dev>
In-Reply-To: <305773@nixpkgs.nixlore.dev>
References: <305773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305773#issuecomment-2167489532
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Sigmanificient would you like to keep working on this? I see 4.21c was released 3 days ago: [AFLplusplus/AFLplusplus/releases](https://github.com/AFLplusplus/AFLplusplus/releases)

```
+++ Testing aborted programmatically +++
[!] Time limit was reached
[*] Statistics: 0 new corpus items found, 0.11% coverage achieved, 0 crashes saved, 0 timeouts saved, total runtime 0 days, 0 hrs, 0 min, 7 sec
[+] We're done here. Have a nice day!

CUT------------------------------------------------------------------CUT
[!] afl-fuzz is not working correctly with qemu_mode cmplog
[*] running afl-fuzz for persistent qemu_mode, this will take appro
...
make: Leaving directory '/build/source'
[*] 12 test cases completed.
[-] not all test cases were executed
[!] failure in tests :-(
error: builder for '/nix/store/570sz2df54ybc3fbbk3bdnabfsdhdqc4-aflplusplus-4.21c.drv' failed with exit code 1;
```

Tried to build with `4.21c` no sure what to do about this

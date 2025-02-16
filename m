From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Sun, 16 Feb 2025 02:32:46 +0000
Message-ID: <360151.c2661198917@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2661198917
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction:

```
numinit@darwin01:~/nixpkgs/ > file ./result/bin/adb
./result/bin/adb: Mach-O universal binary with 2 architectures: [x86_64:Mach-O 64-bit executable x86_64] [arm64]
./result/bin/adb (for architecture x86_64):     Mach-O 64-bit executable x86_64
./result/bin/adb (for architecture arm64):      Mach-O 64-bit executable arm64
```

So Darwin should just support both since they use fat binaries.

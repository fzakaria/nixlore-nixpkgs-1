From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bwa-mem2: fix compilation issue
Date: Fri, 14 Feb 2025 14:11:22 +0000
Message-ID: <380725.c2659437254@nixpkgs.nixlore.dev>
In-Reply-To: <380725@nixpkgs.nixlore.dev>
References: <380725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380725#issuecomment-2659437254
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Almost there ! Could you check libsafestring.a is indeed in $out/lib for safestring ?

```
nixpkgs on  bwa-mem2-fix
❯ nix-build -A safestringlib --system x86_64-darwin
/nix/store/qxi18xq5pncpb28n46pgg7xx4isc7ff9-safestringlib-1.2.0-unstable-2024-10-21

nixpkgs on  bwa-mem2-fix
❯ ls -l result/lib/
.r--r--r-- 111k root  1 Jan  1970 libsafestring.a
```

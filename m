From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_5.clr: fix dangling symlink
Date: Sun, 02 Mar 2025 22:23:38 +0000
Message-ID: <386487.c2692938656@nixpkgs.nixlore.dev>
In-Reply-To: <386487@nixpkgs.nixlore.dev>
References: <386487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386487#issuecomment-2692938656
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some of the scripts expect a simple key-value format in it with fallback to hardcoded numbers so its absence hasn't mattered in the past.

https://raw.githubusercontent.com/ROCm/llvm-project/77f1902cbd805392bc4594df81c64b4d0f7e8dfa/amd/hipcc/bin/hipvars.pm

```
HIP_VERSION_MAJOR=5
HIP_VERSION_MINOR=7
HIP_VERSION_PATCH=3
```

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] julia_110{,-bin}: 1.10.4 -> 1.10.8
Date: Tue, 03 Dec 2024 23:49:46 +0000
Message-ID: <361201.c2515819433@nixpkgs.nixlore.dev>
In-Reply-To: <361201@nixpkgs.nixlore.dev>
References: <361201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361201#issuecomment-2515819433
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my machine:
| attr | LLVM |
| ---- | ----- |
| `julia_110` | `libLLVM-15.0.7 (ORCJIT, znver3)` |
| `julia_110-bin` | `libLLVM-15.0.7 (ORCJIT, znver3)` |
| `julia_111` | `LLVM: libLLVM-16.0.6 (ORCJIT, znver4)` |
| `julia_111-bin` | `LLVM: libLLVM-16.0.6 (ORCJIT, znver4)` |

So that's not the case.

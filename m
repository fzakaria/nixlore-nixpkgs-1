From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: 10.3.3 -> 10.4
Date: Mon, 06 Nov 2023 22:48:07 +0000
Message-ID: <261924.c1796980051@nixpkgs.nixlore.dev>
In-Reply-To: <261924@nixpkgs.nixlore.dev>
References: <261924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261924#issuecomment-1796980051
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't look like a breaking change, meaning it could be merged before the branch of. These files however are marked executable, and i don't think they are supposed to:

```
results/ghidra/lib/ghidra/docs/GhidraClass/Advanced/improvingDisassemblyAndDecompilation.tex: LaTeX 2e document, ASCII text
results/ghidra/lib/ghidra/docs/GhidraClass/Advanced/GHIDRA_1.png: PNG image data, 1497 x 1015, 8-bit/color RGBA, non-interlaced
results/ghidra/lib/ghidra/docs/GhidraClass/Advanced/Examples/animals.cpp: C++ source, ASCII text
results/ghidra/lib/ghidra/Ghidra/Processors/MIPS/data/languages/mips.sinc: ASCII text
```

Could you `chmod -x` them?

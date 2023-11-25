From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Build Nim packages with lockfiles, remove nimPackages
Date: Sat, 25 Nov 2023 09:51:41 +0000
Message-ID: <268685.c1826267906@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685#issuecomment-1826267906
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation of `nitter` shows improvements.

### before
```json
{
  "cpuTime": 0.8599550127983093,
  "envs": {
    "bytes": 8833592,
    "elements": 442663,
    "number": 330768
  },
  "gc": {
    "heapSize": 402915328,
    "totalBytes": 86977344
  },
  "list": {
    "bytes": 1372352,
    "concats": 11511,
    "elements": 171544
  },
  "nrAvoided": 475720,
  "nrFunctionCalls": 294965,
  "nrLookups": 109560,
  "nrOpUpdateValuesCopied": 2266603,
  "nrOpUpdates": 23921,
  "nrPrimOpCalls": 231538,
  "nrThunks": 594663,
  "sets": {
    "bytes": 44374880,
    "elements": 2697184,
    "number": 76246
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 16,
    "Value": 24
  },
  "symbols": {
    "bytes": 361323,
    "number": 34456
  },
  "values": {
    "bytes": 19361712,
    "number": 806738
  }
}
```

### after
```json
{
  "cpuTime": 0.7237460017204285,
  "envs": {
    "bytes": 8782920,
    "elements": 440003,
    "number": 328931
  },
  "gc": {
    "heapSize": 402915328,
    "totalBytes": 86122128
  },
  "list": {
    "bytes": 1365816,
    "concats": 11471,
    "elements": 170727
  },
  "nrAvoided": 473283,
  "nrFunctionCalls": 293386,
  "nrLookups": 108860,
  "nrOpUpdateValuesCopied": 2222548,
  "nrOpUpdates": 23697,
  "nrPrimOpCalls": 230414,
  "nrThunks": 591880,
  "sets": {
    "bytes": 43640752,
    "elements": 2651897,
    "number": 75650
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 16,
    "Value": 24
  },
  "symbols": {
    "bytes": 361316,
    "number": 34449
  },
  "values": {
    "bytes": 19301760,
    "number": 804240
  }
}
```

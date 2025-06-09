From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spral: 2025.01.08 -> 2025.05.20
Date: Mon, 09 Jun 2025 09:42:08 +0000
Message-ID: <386858.c2955257243@nixpkgs.nixlore.dev>
In-Reply-To: <386858@nixpkgs.nixlore.dev>
References: <386858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386858#issuecomment-2955257243
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks darwin: 
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hwkhfxfwy2bvp1s3hkvqgcvq5nyp9a98-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation spral-2025.05.20: ERROR: pattern \[\'lsmrt\'\,\ files\(\'lsmr.f90\'\)\]\, doesn't match anything in file 'tests/meson.build'
```

I can't push here, so I'll open a new one

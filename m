From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 137.0.2-1 -> 138.0.1-2
Date: Sat, 03 May 2025 09:29:07 +0000
Message-ID: <403622.c2848539539@nixpkgs.nixlore.dev>
In-Reply-To: <403622@nixpkgs.nixlore.dev>
References: <403622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403622#issuecomment-2848539539
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated but does not build:

```
applying LibreWolf patch: patches/macos-import-vector.patch
patching file security/sandbox/mac/Sandbox.h
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file security/sandbox/mac/Sandbox.h.rej
```

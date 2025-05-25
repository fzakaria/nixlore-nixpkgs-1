From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc15, gccgo15, gfortran15, gnat15: init at 15.1.0
Date: Sun, 25 May 2025 19:14:02 +0000
Message-ID: <401948.c2908024307@nixpkgs.nixlore.dev>
In-Reply-To: <401948@nixpkgs.nixlore.dev>
References: <401948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401948#issuecomment-2908024307
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, all *-darwin builds fail, each differently:
```
Configuration aarch64-apple-darwin not supported
```

```
applying patch /nix/store/q4jsgzk16kz67lll5mw0d2p7p6ggap8s-libgcc-darwin-detection.patch
patching file libgcc/config.host
Hunk #1 FAILED at 236.
```

All builds on Hydra: https://hydra.nixos.org/eval/1815571?filter=15#tabs-new

From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't mark tk as broken on Darwin
Date: Wed, 20 Nov 2024 20:42:38 +0000
Message-ID: <357222.r2449660285@nixpkgs.nixlore.dev>
In-Reply-To: <357222@nixpkgs.nixlore.dev>
References: <357222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357222#pullrequestreview-2449660285
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

According to ofborg, tk 9.0 fails to build on x86_64-darwin.

```
/private/tmp/nix-build-tk-9.0.0.drv-0/source/unix/../macosx/tkMacOSXDraw.c:1290:43: error: property 'currentDrawingAppearance' not found on object of type 'NSAppearance'
            NSAppearance *current = NSAppearance.currentDrawingAppearance;
                                                 ^
```

Tcl 8.5 (a dependency of tk) also fails to build.

(still waiting for aarch64-darwin)

The commit message should be formatted according to:

* https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
* https://github.com/NixOS/nixpkgs/tree/master/pkgs#commit-conventions

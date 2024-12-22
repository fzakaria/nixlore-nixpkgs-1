From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] inkscape: 1.3.2 -> 1.4
Date: Sun, 22 Dec 2024 15:38:56 +0000
Message-ID: <366809.c2558496117@nixpkgs.nixlore.dev>
In-Reply-To: <366809@nixpkgs.nixlore.dev>
References: <366809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366809#issuecomment-2558496117
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the darwin failures could be sandbox related, but I am not sure.

inkscape-extensions.textext fails with:

```
Running phase: buildPhase
[TexText][INFO    ]: Using `inkscape-executable` = `/nix/store/8ffncb8smg548byaix19g0nxj7rv3p5w-inkscape-1.4/bin/inkscape`
Traceback (most recent call last):
  File "/private/tmp/nix-build-textext-1.10.2.drv-0/source/textext/requirements_check.py", line 630, in find_inkscape_1_3
    import inkex.command as iec
ModuleNotFoundError: No module named 'inkex'
```

From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: automatic-ripping-machine
Date: Fri, 25 Jul 2025 18:09:56 +0000
Message-ID: <370710.c3119854816@nixpkgs.nixlore.dev>
In-Reply-To: <370710@nixpkgs.nixlore.dev>
References: <370710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370710#issuecomment-3119854816
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it running with quick sync support by any chance? I didn't get to building handbrake with the intel media SDK.

Not sure, I'm using `nixpkgs#handbrake` like this:
```nix
HANDBRAKE_CLI = "/usr/bin/env \"LD_LIBRARY_PATH=/run/opengl-driver/lib:$LD_LIBRARY_PATH\" '${getExe pkgs.handbrake}'";
```
which makes it work for Nvidia (I think, I haven't actually tried transcoding, but it offers the option at least).

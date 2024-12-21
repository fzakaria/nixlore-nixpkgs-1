From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gauntlet
Date: Sat, 21 Dec 2024 06:41:54 +0000
Message-ID: <364534.c2558023838@nixpkgs.nixlore.dev>
In-Reply-To: <364534@nixpkgs.nixlore.dev>
References: <364534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364534#issuecomment-2558023838
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schradert I get this error continously when trying to add it through flakes 
```nix
warning: Git tree '/home/genga/nix_config' is dirty
building the system configuration...
warning: Git tree '/home/genga/nix_config' is dirty
error (ignored): error: opening directory '"/tmp/nix-build-gauntlet-v11-npm-deps.drv-1"': Too many open files
error (ignored): error: opening directory '"/nix/store/dhxc4j1nmc6hm4yqv65hlxw4lq7kddnw-gauntlet-v11-npm-deps.drv.chroot"': Too many open files
error: opening directory '"/nix/store/dw0hnr2gsxgaasaf1pd3m81njvkz3wfb-ttf-parser-0.25.1"': Too many open files
```
Don't really know what the issue is.

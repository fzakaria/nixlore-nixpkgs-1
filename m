From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: add meta.mainProgram attribute
Date: Tue, 14 Nov 2023 01:54:39 +0000
Message-ID: <267330.c1809414221@nixpkgs.nixlore.dev>
In-Reply-To: <267330@nixpkgs.nixlore.dev>
References: <267330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267330#issuecomment-1809414221
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `librewolf` will already run from `nix run nixpkgs#librewolf`. See [nix run documentation](https://github.com/NixOS/nix/blob/2afe2e4fbc329c15a63e409c4ea71d845c56a712/src/nix/run.md?plain=1#L44).

I got this warning while trying to use LibreWolf with [nixpak](https://github.com/nixpak/nixpak)
```
building the system configuration...
warning: Git tree '/home/guanranwang/Documents/Projects/git-repos/github.com/Guanran928/flake' is dirty
trace: warning: getExe: Package "librewolf-unwrapped-119.0-5" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".
```

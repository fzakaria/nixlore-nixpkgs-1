From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: add updateScript
Date: Thu, 21 Mar 2024 17:59:06 +0000
Message-ID: <297627.c2013186282@nixpkgs.nixlore.dev>
In-Reply-To: <297627@nixpkgs.nixlore.dev>
References: <297627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297627#issuecomment-2013186282
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!

```
nixos/nixpkgs git:(jc/davinci-updateScript*)nix-shell maintainers/scripts/update.nix --argstr package davinci-resolve
these 2 derivations will be built:
  /nix/store/smp9yvjy8dng6qgz6n00whv1xgy0dg1g-update-davinci-resolve.drv
  /nix/store/5jrymbggxnd73famrfbm7wxw1qzcp367-packages.json.drv
building '/nix/store/smp9yvjy8dng6qgz6n00whv1xgy0dg1g-update-davinci-resolve.drv'...
building '/nix/store/5jrymbggxnd73famrfbm7wxw1qzcp367-packages.json.drv'...

Going to be running update for following packages:
 - davinci-resolve-18.6.5

Press Enter key to continue...

Running update for:
 - davinci-resolve-18.6.5: UPDATING ...
 - davinci-resolve-18.6.5: DONE.

Packages updated!
```

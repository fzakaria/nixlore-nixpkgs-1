From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] museum: 0.9.53 -> 0.9.81
Date: Sat, 18 Jan 2025 01:44:53 +0000
Message-ID: <374600.c2599460115@nixpkgs.nixlore.dev>
In-Reply-To: <374600@nixpkgs.nixlore.dev>
References: <374600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374600#issuecomment-2599460115
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used the same `nix-update-script` on the older version and the script could perform the upgrade (0.9.53 -> 0.9.81) just fine!
```
❯ nix-shell maintainers/scripts/update.nix --argstr package museum
this derivation will be built:
  /nix/store/2wsah7js43awhf6q3bad43d8b7avws14-packages.json.drv
building '/nix/store/2wsah7js43awhf6q3bad43d8b7avws14-packages.json.drv'...

Going to be running update for following packages:
 - museum-0.9.53

Press Enter key to continue...

Running update for:
 - museum-0.9.53: UPDATING ...
 - museum-0.9.53: DONE.

Packages updated!
```

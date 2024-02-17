From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bind: 9.18.21 -> 9.18.24 #288662
Date: Sat, 17 Feb 2024 18:37:14 +0000
Message-ID: <289554.c1950279224@nixpkgs.nixlore.dev>
In-Reply-To: <289554@nixpkgs.nixlore.dev>
References: <289554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289554#issuecomment-1950279224
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to the commit with bind update is f896ce73af919e29890120865a4222b2630f3126 in master branch, and my system now switched into it 
host os: `Linux 6.7.5, NixOS, 24.05 (Uakari), 24.05.20240217.f896ce7`

and I cant find 896ce73af919e29890120865a4222b2630f3126 (and prior), can you help me?

```
[root@nixos:/etc/nixos]# nix flake update && nixos-rebuild -v --check --keep-going switch --flake .
error:
       … while updating the lock file of flake 'path:/etc/nixos?lastModified=1708194493&narHash=sha256-cdQdEzTWQVUd8VKpvGoTHuwLjHFeXNwocw3r9FfZh9o%3D'

       … while updating the flake input 'nixpkgs'

       … while fetching the input 'github:nixos/nixpkgs/896ce73af919e29890120865a4222b2630f3126'

       error: unable to download 'https://api.github.com/repos/nixos/nixpkgs/commits/896ce73af919e29890120865a4222b2630f3126': HTTP error 422

       response body:

       {
         "message": "No commit found for SHA: 896ce73af919e29890120865a4222b2630f3126",
         "documentation_url": "https://docs.github.com/rest/commits/commits#get-a-commit"
       }

```

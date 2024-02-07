From: "luzpaz" <luzpaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please rename calculix to calculix-ccx in order to distinguish from calculix-cgx
Date: Wed, 07 Feb 2024 19:37:31 +0000
Message-ID: <287052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287052
X-GitHub-Login: luzpaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Calculix nixos package [^1] is a Finite Element library. There are 2 applications it is distributed with: ccx [^2] (aka 'CrunchiX')  and cgx [^3] (aka 'GraphiX') 

Per the package info in nixpkgs we can see that the calculix packaged is `ccx_$version.src.tar.bz2` 

https://github.com/NixOS/nixpkgs/blob/aef7c94e241b5ed09413fdc4a26eb12337b192db/pkgs/applications/science/math/calculix/default.nix#L9-L12

In repology we can see there are 2 different packages 
https://repology.org/project/calculix-ccx & https://repology.org/project/calculix-cgx

Therefore, I recommend renaming the nixos 'calculix' package to 'calculix-ccx'

[^1]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/science/math/calculix
[^2]: http://www.dhondt.de/ccx_2.21.pdf
[^3]: http://www.dhondt.de/cgx_2.21.pdf

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287052

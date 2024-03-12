From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: init
Date: Tue, 12 Mar 2024 11:45:48 +0000
Message-ID: <294923.r1930827762@nixpkgs.nixlore.dev>
In-Reply-To: <294923@nixpkgs.nixlore.dev>
References: <294923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294923#pullrequestreview-1930827762
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my view:
* Usually in program modules, there's a let-binding at the top with
```nix
let
  cfg = config.programs.nh;
in
```
which helps avoid redundancy / improve readability
* The other `mdDoc` usages can be removed as well

Otherwise seems ok to me

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qmplay2: 24.04.07 -> 24.06.16
Date: Fri, 26 Jul 2024 11:37:04 +0000
Message-ID: <321056.c2252575832@nixpkgs.nixlore.dev>
In-Reply-To: <321056@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056#issuecomment-2252575832
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please rebase on current `master`, then as the CI mentions:

```
Please run the following in `nix-shell`:
nixfmt 'pkgs/by-name/qm/qmplay2/package.nix' 'pkgs/by-name/qm/qmplay2/sources.nix'
```

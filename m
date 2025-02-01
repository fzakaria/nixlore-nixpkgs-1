From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Sat, 01 Feb 2025 13:09:28 +0000
Message-ID: <370750.c2628947764@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2628947764
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ncurses` (stdenv) broken on case sensitive aarch64-darwin
```
       > ERROR: noBrokenSymlinks: the symlink /nix/store/8kmvb9l3wkl0vxvvm6p1637ri7psz3m8-ncurses-6.4.20221231/share/terminfo/n/NCR260VT300WPP points to a missing target: /nix/store/8kmvb9l3wkl0vxvvm6p1637ri7psz3m8-ncurses-6.4.20221231/share/terminfo/n/ncr260vt300wpp
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/xhjlrkns09n8apcsjga80b542fsng83a-ncurses-6.4.20221231.drv'.
```

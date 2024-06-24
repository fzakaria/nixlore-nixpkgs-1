From: "martijnbastiaan" <martijnbastiaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghdl-gcc: init at 4.1.0
Date: Mon, 24 Jun 2024 21:07:30 +0000
Message-ID: <322259.c2187403969@nixpkgs.nixlore.dev>
In-Reply-To: <322259@nixpkgs.nixlore.dev>
References: <322259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322259#issuecomment-2187403969
X-GitHub-Login: martijnbastiaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 322259`:

```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/322259/head:refs/nixpkgs-review/1
remote: Enumerating objects: 7460, done.
remote: Counting objects: 100% (4761/4761), done.
remote: Compressing objects: 100% (599/599), done.
remote: Total 7460 (delta 4356), reused 4416 (delta 4119), pack-reused 2699
Receiving objects: 100% (7460/7460), 5.83 MiB | 24.28 MiB/s, done.
Resolving deltas: 100% (5132/5132), completed with 1130 local objects.
From https://github.com/NixOS/nixpkgs
 * [new branch]                master                -> refs/nixpkgs-review/0
 * [new ref]                   refs/pull/322259/head -> refs/nixpkgs-review/1
$ git worktree add /home/martijn/.cache/nixpkgs-review/pr-322259/nixpkgs 525a63b1cd6d0ecc454ac49574b0a7bf4633eefb
Preparing worktree (detached HEAD 525a63b1cd6d)
Updating files: 100% (41803/41803), done.
HEAD is now at 525a63b1cd6d Merge pull request #322175 from r-ryantm/auto-update/kitex
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/martijn/.cache/nixpkgs-review/pr-322259/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff dca53242136200003e6bb66c1ff2868843764ad3
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/martijn/.cache/nixpkgs-review/pr-322259/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package added:
ghdl-gcc (init at 4.1.0)

7 packages updated:
ghdl-llvm ghdl-mcode python3.11-cocotb python3.11-myhdl-unstable python3.12-cocotb python3.12-myhdl-unstable yosys-ghdl

$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/martijn/.cache/nixpkgs-review/pr-322259/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/322259

12 packages built:
ghdl ghdl-gcc ghdl-llvm python311Packages.cocotb python311Packages.cocotb.dist python311Packages.myhdl python311Packages.myhdl.dist python312Packages.cocotb python312Packages.cocotb.dist python312Packages.myhdl python312Packages.myhdl.dist yosys-ghdl

$ /nix/store/bypzxxc6bzd4ymr3y36j9fwpfl3a16kd-nix-2.11.1/bin/nix-shell /home/martijn/.cache/nixpkgs-review/pr-322259/shell.nix
```

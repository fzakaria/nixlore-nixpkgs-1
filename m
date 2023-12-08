From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: use absolute binary paths instead of relative paths
Date: Fri, 08 Dec 2023 16:00:20 +0000
Message-ID: <270444.r1772517745@nixpkgs.nixlore.dev>
In-Reply-To: <270444@nixpkgs.nixlore.dev>
References: <270444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270444#pullrequestreview-1772517745
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 270444"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/270444/head:refs/nixpkgs-review/1
$ git worktree add /home/illustris/.cache/nixpkgs-review/pr-270444-1/nixpkgs d996452779de10baca8631d95e6d689be28c317d
Preparing worktree (detached HEAD d996452779de)
Updating files: 100% (38414/38414), done.
HEAD is now at d996452779de Merge pull request #272825 from r-ryantm/auto-update/dwarfs
$ git merge --no-commit --no-ff 5b0b54d7674e57608294a4bfc1cf8e6273864f94
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-270444-1/nixpkgs nixpkgs-overlays=/run/user/1000/tmp_3u42fdr --extra-experimental-features nix-command no-url-literals
--no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/illustris/.cache/nixpkgs-review/pr-270444-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/270444

13 packages built:
ceph ceph-client ceph-csi ceph.dev ceph.doc libceph ceph.man qemu_full qemu_full.debug qemu_full.ga sambaFull sambaFull.dev sambaFull.man
```

Reviewed-by: illustris <illustris@users.noreply.github.com>

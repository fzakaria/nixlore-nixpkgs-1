From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdiary: init at 0.1.0
Date: Fri, 04 Oct 2024 10:28:21 +0000
Message-ID: <345894.c2393379824@nixpkgs.nixlore.dev>
In-Reply-To: <345894@nixpkgs.nixlore.dev>
References: <345894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345894#issuecomment-2393379824
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 345894"`:
```sh
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/345894/head:refs/nixpkgs-review/1
Desde https://github.com/NixOS/nixpkgs
 + f4207a796ef4...0a89d2432afe refs/pull/345894/head -> refs/nixpkgs-review/1  (actualización forzada)
$ git worktree add /home/sergio/.cache/nixpkgs-review/pr-345894-5/nixpkgs f207b543e2c3b0c14a461dd3ea50f6af55781db1
Preparando árbol de trabajo (HEAD desacoplado f207b543e2c3)
Actualizando archivos: 100% (43535/43535), listo.
HEAD está ahora en f207b543e2c3 brainflow: 5.13.3 -> 5.14.0 (#345939)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/sergio/.cache/nixpkgs-review/pr-345894-5/nixpkgs nixpkgs-overlays=/tmp/tmpoj36uhug -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 0a89d2432afe50cab61b5758b91c3f2fee95f8b5
Fusión automática fue bien; detenida antes del commit como se solicitó
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/sergio/.cache/nixpkgs-review/pr-345894-5/nixpkgs nixpkgs-overlays=/tmp/tmpoj36uhug -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package added:
rdiary (init at 0.1.0)

$ nix build --file /nix/store/wv6yx1iq5v90jcv03c2v5wyyfbz3xpx7-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/sergio/.cache/nixpkgs-review/pr-345894-5/nixpkgs nixpkgs-overlays=/tmp/tmpoj36uhug' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/sergio/.cache/nixpkgs-review/pr-345894-5/nixpkgs --argstr nixpkgs-config-path /tmp/tmpeufej34c.nix --argstr attrs-path /home/sergio/.cache/nixpkgs-review/pr-345894-5/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/345894

1 package built:
rdiary

$ /nix/store/1fp0ggfyfgn6ydsgc8sdwqv5n5gn9nal-nix-2.18.8/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/sergio/.cache/nixpkgs-review/pr-345894-5/nixpkgs --argstr nixpkgs-config-path /tmp/tmpeufej34c.nix --argstr attrs-path /home/sergio/.cache/nixpkgs-review/pr-345894-5/attrs.nix --nix-path 'nixpkgs=/home/sergio/.cache/nixpkgs-review/pr-345894-5/nixpkgs nixpkgs-overlays=/tmp/tmpoj36uhug' /nix/store/wv6yx1iq5v90jcv03c2v5wyyfbz3xpx7-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
```

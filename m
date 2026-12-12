From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cockpit-files, cockpit-machines, cockpit-podman, cockpit-zfs: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 05:44:44 +0000
Message-ID: <600989.c7645656291@nixpkgs.nixlore.dev>
In-Reply-To: <600989@nixpkgs.nixlore.dev>
References: <600989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600989#issuecomment-7645656291
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600989`
Commit: [`626986391a4cfd0f3c2c321f13fc3a044baebf3a`](https://github.com/NixOS/nixpkgs/commit/626986391a4cfd0f3c2c321f13fc3a044baebf3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/626986391a4cfd0f3c2c321f13fc3a044baebf3a..pull/600989/head))
Merge: [`7aa2e08506ebb85b1008c3301f1cc71d752ce8b6`](https://github.com/NixOS/nixpkgs/commit/7aa2e08506ebb85b1008c3301f1cc71d752ce8b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48871062052/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m56y2d1k3czss71jlc8c6ka8sfr3cibd-cockpit-machines-360 \
  /nix/store/x005zyan7j7g97ij6y41y740gkvz3pqa-cockpit-files-47 \
  /nix/store/wgzlz84kx221ha8fkhbxvp2b9dvgyzsp-cockpit-zfs-1.3.0 \
  /nix/store/521cjgz08h5qf4yz6c6zbb4wc2m4n7z6-cockpit-podman-133
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w9klgfbs33dps5madib5bd0pgzlclsbc-cockpit-machines-360 \
  /nix/store/6a5h36zm1d3h299f8rqkhfh5v2fay67f-cockpit-zfs-1.3.0 \
  /nix/store/fjslq5yfx78cjpb2cjzkdafiqx0imwln-cockpit-podman-133 \
  /nix/store/dp8fr9shqhpigf91x7jsw3sfj7z2z83b-cockpit-files-47
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cockpit-files
- cockpit-podman
- cockpit-machines
- cockpit-zfs

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cockpit-podman
- cockpit-files
- cockpit-machines
- cockpit-zfs

From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d.application: 7.2 -> 7.3
Date: Fri, 12 Apr 2024 14:03:27 +0000
Message-ID: <303120.c2051825750@nixpkgs.nixlore.dev>
In-Reply-To: <303120@nixpkgs.nixlore.dev>
References: <303120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303120#issuecomment-2051825750
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 303120` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- sweethome3d.application
- sweethome3d.furniture-editor
- sweethome3d.textures-editor
```
ashuramaru@unsigned-int16:~/Documents/development/nixpkgs $ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/5dmcfzmk7n0488cjvl16zaynj9x2kacy-nix-info
copying path '/nix/store/5dmcfzmk7n0488cjvl16zaynj9x2kacy-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.20+rpt-rpi-2712, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

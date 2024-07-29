From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.llscheck: init at 0.5.0-1
Date: Mon, 29 Jul 2024 08:44:23 +0000
Message-ID: <330645.c2255351009@nixpkgs.nixlore.dev>
In-Reply-To: <330645@nixpkgs.nixlore.dev>
References: <330645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330645#issuecomment-2255351009
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `vimPluginsUpdater` failure on darwin is quite weird:
> 
> ```
> sourcing setup hook '/nix/store/afp5p3i50sfvx70nc4v7zmy76xhjp5c4-ruby-3.1.6/nix-support/setup-hook'
> sourcing setup hook '/nix/store/5a3qq4isbj5wl1wvzf302z2hjyb7rbdy-sdkroot-10.12.4/nix-support/setup-hook'
> sourcing setup hook '/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh'
> sourcing setup hook '/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh'
> sourcing setup hook '/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh'
> sourcing setup hook '/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh'
> sourcing setup hook '/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh'
> sourcing setup hook '/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh'
> sourcing setup hook '/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh'
> sourcing setup hook '/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh'
> sourcing setup hook '/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh'
> sourcing setup hook '/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh'
> sourcing setup hook '/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh'
> sourcing setup hook '/nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh'
> sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
> calling 'envHostTargetHook' function hook 'addGemPath' /nix/store/ag3zgvy4r4yq98ra41i4qy4nglihg52h-apple-framework-CoreFoundation
> calling 'envHostTargetHook' function hook 'addRubyLibPath' /nix/store/ag3zgvy4r4yq98ra41i4qy4nglihg52h-apple-framework-CoreFoundation
> calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/ag3zgvy4r4yq98ra41i4qy4nglihg52h-apple-framework-CoreFoundation
> patching script interpreter paths in /nix/store/db9i1s6yhb24kg4s8lwmg3f0cp3bgqrx-gen-bin-stubs
> /nix/store/db9i1s6yhb24kg4s8lwmg3f0cp3bgqrx-gen-bin-stubs: interpreter directive changed from "#!/usr/bin/env ruby" to "/nix/store/afp5p3i50sfvx70nc4v7zmy76xhjp5c4-ruby-3.1.6/bin/ru>
> sed: couldn't open temporary file /nix/store/sedVn4wbd: Operation not permitted
> ```
> 
> Also, `nix build github:mrcjkb/nixpkgs/llscheck#vimPluginsUpdater --system aarch64-darwin` succeeds so I don't know what is happening there.

@GaetanLepage How come this involves the vimPluginsUpdater ? no vim files were touched .

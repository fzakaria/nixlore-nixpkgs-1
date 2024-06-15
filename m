From: "Nossea" <Nossea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: obsidian
Date: Sat, 15 Jun 2024 08:16:17 +0000
Message-ID: <320012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320012
X-GitHub-Login: Nossea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build obsidian

Example:
```nix
...
environment.systemPackages = with pkgs; 
[
	obsidian
];
```

### Build log

```nix
warning: Git tree '/home/nossea/Nixos/nixos-config' is dirty
building the system configuration...
warning: Git tree '/home/nossea/Nixos/nixos-config' is dirty
trace: warning: The option `services.xserver.xkbVariant' defined in `/nix/store/ks537v7bbdyf30sfkfqkm6cfd8p7nrjq-source/modules/outdoors/desktop-enviornments/kde-plasma.nix' has been renamed to `services.xserver.xkb.variant'.
trace: warning: The option `services.xserver.layout' defined in `/nix/store/ks537v7bbdyf30sfkfqkm6cfd8p7nrjq-source/modules/outdoors/desktop-enviornments/kde-plasma.nix' has been renamed to `services.xserver.xkb.layout'.
trace: warning: The option `services.xserver.displayManager.sddm.enable' defined in `/nix/store/ks537v7bbdyf30sfkfqkm6cfd8p7nrjq-source/modules/outdoors/desktop-enviornments/kde-plasma.nix' has been renamed to `services.displayManager.sddm.enable'.
these 25 derivations will be built:
  /nix/store/01l1ibpqhab8417iznq2ci8ybdyzayfh-obsidian.desktop.drv
  /nix/store/hpybn12g5ny53hbyvrlvzdl3hpk392ql-builder.pl.drv
  /nix/store/3h85946vxpk5npnaqwd9fhcnl3dx3qbf-obsidian-1.6.3.tar.gz.drv
  /nix/store/rw2pz3ypx328ijl7mvaaxfqjbxycn6cj-obsidian-logo-gradient.svg.drv
  /nix/store/mw3s597jmh5vj246zv4a5j5ryd0js647-obsidian-1.6.3.drv
  /nix/store/jvbps8fjjqi2dxk3g7c6jwil8nrwijhw-system-path.drv
  /nix/store/ll5nl08knax4sqw8xwf3vp7567cmcvlp-dbus-1.drv
  /nix/store/0igl0khirpi90d5q0mari245x7hdr40l-X-Restart-Triggers-dbus.drv
  /nix/store/24b9s242acr57zaj2s0jzcxgnv92yid1-unit-pipewire.socket-disabled.drv
  /nix/store/2aairzwnfxpk7qmvzg8w63v56ixj3gfa-unit-systemd-vconsole-setup.service-disabled.drv
  /nix/store/4kfh8xrjykacbb19ydrigl3f6hhlq7wb-unit-console-getty.service-disabled.drv
  /nix/store/gbzmkbxlpvbgsnn0cb63lgjklkcz6hn7-stage-2-init.sh.drv
  /nix/store/gnzgq429fvg9qpw89ab7ir4hrh064m56-unit-wireplumber.service-disabled.drv
  /nix/store/mq3hzgdxfyaz5n2v5xph2i52lzab44hy-unit-accounts-daemon.service.drv
  /nix/store/njv4k8v20rzw391blmbcnlfccxkj4j0h-unit-pipewire.service-disabled.drv
  /nix/store/rf59mc3fhagj11p1dndwmf40kl188hjh-unit-dbus.service.drv
  /nix/store/r30ahlabpkrrz5a9gays66smf9k5mh4x-X-Restart-Triggers-polkit.drv
  /nix/store/sldbni2dibp9kkxzsmd50qnz2bzbf1vd-unit-polkit.service.drv
  /nix/store/nzypbvwlfqikb69h1k6bixap8gc41mc1-system-units.drv
  /nix/store/qm70affni53rramkh8dlx9srimc937c9-boot.json.drv
  /nix/store/skkyz49nj6y7syd07xj25c3fj9gp143k-unit-dbus.service.drv
  /nix/store/ynhw15c2x1dmxv4ib9y35pjqrawn8374-ensure-all-wrappers-paths-exist.drv
  /nix/store/zn0fpzm202fhag0hpfiqq0whdlsyah0f-user-units.drv
  /nix/store/zg0wq87rf42y564hf8qvwcg5lnsnm3mk-etc.drv
  /nix/store/wd7xgbicxiznk8y6nqsmsajr0ssb536h-nixos-system-nixos-24.11.20240609.c7b821b.drv
these 27 paths will be fetched (5.96 MiB download, 35.43 MiB unpacked):
  /nix/store/m3b3ajx30wkc21n4m9xf2ldl7v78aa5s-curl-8.7.1
  /nix/store/wz4m1wx040hikbvpm57b32i0ixi5h4ap-curl-8.7.1-bin
  /nix/store/bvh660f0s4sbl10m58fkz8iqp71iqf7r-curl-8.7.1-dev
  /nix/store/xvfn982i105iwpyy8vdz1cf8cbf3rknd-curl-8.7.1-man
  /nix/store/s0q8hj1axhak1ilq6nyny88xr0g0f9d1-die-hook
  /nix/store/xx7x1dwybpssfhq8yikvzz38bh3yrq97-file-5.45
  /nix/store/0j411cglr2khq4vd0ldygfhc30486i99-getconf-glibc-2.39-52
  /nix/store/4i0j14zymvlngyyhq2254f4g9m9my98y-gnu-config-2024-01-01
  /nix/store/cdzpn0rdq810aknww3w9fy3wmw9ixr66-gnumake-4.4.1
  /nix/store/1dkffxv48i8w75dl72rd5bm88p16kvyd-libkrb5-1.21.2
  /nix/store/1i242sq11fh63l6xw15xi9bihik9xg25-libkrb5-1.21.2-dev
  /nix/store/apgkacswgpsi921ciavm42vmi6hbwj9c-libssh2-1.11.0
  /nix/store/6kqw9f22a7z3c9822cn3rvhlrddfs4ld-libssh2-1.11.0-dev
  /nix/store/1bmd2z777d232v0ikizk1h46vq881q0k-make-shell-wrapper-hook
  /nix/store/4p1i5wi39mvzh8n4cnfis1f36p5831l5-mirrors-list
  /nix/store/8zmxdjd25x8w494plgb61byxrn3n3wbp-nghttp2-1.61.0
  /nix/store/z6i13v50c8z5p9y2zr0nhnls2jd5pini-nghttp2-1.61.0-dev
  /nix/store/rksy2w3fz3rcb20s7nml6pv8nwsslc7r-nghttp2-1.61.0-lib
  /nix/store/favi04rnwy1jgnahqv33pjkccsrlj1mh-openssl-3.0.13
  /nix/store/cgrhrh0bizyz5r05v74m0m590jl6v95d-openssl-3.0.13-bin
  /nix/store/qj7xqrfka9qa6g4rlrncdjvn5g3555db-openssl-3.0.13-dev
  /nix/store/nbad47q0m0m9c5xid7zh05hiknwircbp-patchelf-0.15.0
  /nix/store/rg6agzlb4gcl4w2126m16qm4mgr8jgi6-stdenv-linux
  /nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux
  /nix/store/3l2slg0imdwfcqh3pazl3mdgdbsmvki2-texinfo-7.0.3
  /nix/store/bq6xbl9cq6hkcn65mz2fzc2k38xiv87h-update-autotools-gnu-config-scripts-hook
  /nix/store/mkn6p89x3raxq12zy8fgb5wjnnacw42p-xkb-validated
copying path '/nix/store/mkn6p89x3raxq12zy8fgb5wjnnacw42p-xkb-validated' from 'https://cache.nixos.org'...
copying path '/nix/store/4i0j14zymvlngyyhq2254f4g9m9my98y-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/0j411cglr2khq4vd0ldygfhc30486i99-getconf-glibc-2.39-52' from 'https://cache.nixos.org'...
copying path '/nix/store/xx7x1dwybpssfhq8yikvzz38bh3yrq97-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/cdzpn0rdq810aknww3w9fy3wmw9ixr66-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nbad47q0m0m9c5xid7zh05hiknwircbp-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3l2slg0imdwfcqh3pazl3mdgdbsmvki2-texinfo-7.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/s0q8hj1axhak1ilq6nyny88xr0g0f9d1-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/4p1i5wi39mvzh8n4cnfis1f36p5831l5-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/xvfn982i105iwpyy8vdz1cf8cbf3rknd-curl-8.7.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/8zmxdjd25x8w494plgb61byxrn3n3wbp-nghttp2-1.61.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1dkffxv48i8w75dl72rd5bm88p16kvyd-libkrb5-1.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/favi04rnwy1jgnahqv33pjkccsrlj1mh-openssl-3.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/rksy2w3fz3rcb20s7nml6pv8nwsslc7r-nghttp2-1.61.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/bq6xbl9cq6hkcn65mz2fzc2k38xiv87h-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/1bmd2z777d232v0ikizk1h46vq881q0k-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/z6i13v50c8z5p9y2zr0nhnls2jd5pini-nghttp2-1.61.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rg6agzlb4gcl4w2126m16qm4mgr8jgi6-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/1i242sq11fh63l6xw15xi9bihik9xg25-libkrb5-1.21.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/apgkacswgpsi921ciavm42vmi6hbwj9c-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cgrhrh0bizyz5r05v74m0m590jl6v95d-openssl-3.0.13-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/qj7xqrfka9qa6g4rlrncdjvn5g3555db-openssl-3.0.13-dev' from 'https://cache.nixos.org'...
building '/nix/store/qm70affni53rramkh8dlx9srimc937c9-boot.json.drv'...
building '/nix/store/hpybn12g5ny53hbyvrlvzdl3hpk392ql-builder.pl.drv'...
building '/nix/store/ynhw15c2x1dmxv4ib9y35pjqrawn8374-ensure-all-wrappers-paths-exist.drv'...
building '/nix/store/01l1ibpqhab8417iznq2ci8ybdyzayfh-obsidian.desktop.drv'...
building '/nix/store/gbzmkbxlpvbgsnn0cb63lgjklkcz6hn7-stage-2-init.sh.drv'...
building '/nix/store/4kfh8xrjykacbb19ydrigl3f6hhlq7wb-unit-console-getty.service-disabled.drv'...
building '/nix/store/njv4k8v20rzw391blmbcnlfccxkj4j0h-unit-pipewire.service-disabled.drv'...
building '/nix/store/24b9s242acr57zaj2s0jzcxgnv92yid1-unit-pipewire.socket-disabled.drv'...
building '/nix/store/2aairzwnfxpk7qmvzg8w63v56ixj3gfa-unit-systemd-vconsole-setup.service-disabled.drv'...
building '/nix/store/gnzgq429fvg9qpw89ab7ir4hrh064m56-unit-wireplumber.service-disabled.drv'...
copying path '/nix/store/6kqw9f22a7z3c9822cn3rvhlrddfs4ld-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m3b3ajx30wkc21n4m9xf2ldl7v78aa5s-curl-8.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/wz4m1wx040hikbvpm57b32i0ixi5h4ap-curl-8.7.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/bvh660f0s4sbl10m58fkz8iqp71iqf7r-curl-8.7.1-dev' from 'https://cache.nixos.org'...
building '/nix/store/3h85946vxpk5npnaqwd9fhcnl3dx3qbf-obsidian-1.6.3.tar.gz.drv'...
building '/nix/store/rw2pz3ypx328ijl7mvaaxfqjbxycn6cj-obsidian-logo-gradient.svg.drv'...
error: hash mismatch in fixed-output derivation '/nix/store/3h85946vxpk5npnaqwd9fhcnl3dx3qbf-obsidian-1.6.3.tar.gz.drv':
         specified: sha256-Eq2cUXjp0XdVeR4t3oG2DUtsKOp3e3nPMMhznUc4BmE=
            got:    sha256-ho8E2Iq+s/w8NjmxzZo/y5aj3MNgbyvIGjk3nSKPLDw=
error: 1 dependencies of derivation '/nix/store/mw3s597jmh5vj246zv4a5j5ryd0js647-obsidian-1.6.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jvbps8fjjqi2dxk3g7c6jwil8nrwijhw-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wd7xgbicxiznk8y6nqsmsajr0ssb536h-nixos-system-nixos-24.11.20240609.c7b821b.drv' failed to build
```

### Additional context

I think it's just a hash mismatch, I know this is a very simple issue but I'm not confident enough in my ability to fix it yet. Sorry.

### Notify maintainers

@AtilaSaraiva
@ConradMearns 
@zaninime
@qbit 
@kashw2 
@w-lfchen 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240609.c7b821b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/rljkm6h18fjvavm6l17jiil8glphc44f-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320012

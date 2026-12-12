From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fcitx5-{gtk,lua,rime,table-extra,table-other}: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 10:22:13 +0000
Message-ID: <601195.c7649864609@nixpkgs.nixlore.dev>
In-Reply-To: <601195@nixpkgs.nixlore.dev>
References: <601195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601195#issuecomment-7649864609
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601195`
Commit: [`e339f94314ca7bb8844d1d9b88d39856e266db6b`](https://github.com/NixOS/nixpkgs/commit/e339f94314ca7bb8844d1d9b88d39856e266db6b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e339f94314ca7bb8844d1d9b88d39856e266db6b..pull/601195/head))
Merge: [`b1fd668617974f8936f587c30101aa42fdaa03c2`](https://github.com/NixOS/nixpkgs/commit/b1fd668617974f8936f587c30101aa42fdaa03c2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48956449177/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ha69j84h2rga1ali7p2245s4vbmw8zs7-fcitx5-table-other-5.1.8 \
  /nix/store/fiqhr1m8vmlgdrh1wlcjrlipsvll5db9-mlterm-3.9.4 \
  /nix/store/kdwrr6ny6pslnq9ipglawdbq5vbhscb9-fcitx5-chinese-addons-5.1.14 \
  /nix/store/fp2f101kzi6rnd110wzhbgwyk5jp9s9j-fcitx5-table-extra-5.1.13 \
  /nix/store/ff22x4n9kjin1lw8llrys7ghkxblnzgm-fcitx5-with-addons-5.1.23 \
  /nix/store/5isq5frgih506lxb6zvwavhldpimzjiy-fcitx5-rime-5.1.16 \
  /nix/store/6rwb1wcznnxx10rykwx7vxhglc1r0b5x-fcitx5-gtk-5.1.7 \
  /nix/store/mdv6h2nqihzzlm73hs88wsz9x6i3hrpi-mlterm-3.9.4 \
  /nix/store/23fvx7ij43vc0nh0afi2p9pnw7181h0v-fcitx5-gtk-5.1.7-dev \
  /nix/store/9bx5aaffhpync6hycynf3zi2iagwikch-fcitx5-sitelen-pona-1.2.0 \
  /nix/store/51v15gcp7ka8byaqs69fdcmjflwfpap0-fcitx5-lua-5.0.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ax9bjax842zsb1qwb092v4rj3s5dlg05-fcitx5-lua-5.0.18 \
  /nix/store/b65wsp0s1sqvl25nj9xvgskc47qbm723-fcitx5-table-other-5.1.8 \
  /nix/store/3jjkjaxcl53qppa86gyfpx8jazvs78dw-fcitx5-gtk-5.1.7-dev \
  /nix/store/z406a466fxcr8jxig5va2wpigrb8shv8-fcitx5-rime-5.1.16 \
  /nix/store/jbj6mmzfynwz09sqabqj0a4wcqc1vhkb-fcitx5-chinese-addons-5.1.14 \
  /nix/store/wzrij96h47gkhvkf24wb7aav262ryhxv-fcitx5-table-extra-5.1.13 \
  /nix/store/p9ys7c0h6xbd83f025244vyyg5hihd35-mlterm-3.9.4 \
  /nix/store/bmp9740sdbhw9537v32fkpjy8345phpb-fcitx5-sitelen-pona-1.2.0 \
  /nix/store/y0nipwqxyw7lcn3p0d7l7jgr1zw05ggx-mlterm-3.9.4 \
  /nix/store/vgrzbxvy8syqqk9ap7vghi112523pbi0-fcitx5-with-addons-5.1.23 \
  /nix/store/illqhfyady5dpvdjcz86bqla2jxvfrir-fcitx5-gtk-5.1.7
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- fcitx5-lua
- fcitx5-rime
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-gtk
- kdePackages.fcitx5-chinese-addons (qt6Packages.fcitx5-chinese-addons)
- fcitx5-sitelen-pona
- mlterm-wayland
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
- mlterm

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- fcitx5-lua
- fcitx5-rime
- fcitx5-table-extra
- fcitx5-table-other
- kdePackages.fcitx5-chinese-addons (qt6Packages.fcitx5-chinese-addons)
- fcitx5-sitelen-pona
- mlterm
- mlterm-wayland
- fcitx5-gtk
- qt6Packages.fcitx5-with-addons (kdePackages.fcitx5-with-addons)

From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cinnamon: Unbreak sessionPath option
Date: Sat, 23 Dec 2023 13:20:29 +0000
Message-ID: <276060.c1868293639@nixpkgs.nixlore.dev>
In-Reply-To: <276060@nixpkgs.nixlore.dev>
References: <276060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276060#issuecomment-1868293639
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is missing

```
`Dez 23 14:18:52 mkg-framework .cinnamon-wrapp[2112]: JS LOG: [LookingGlass/info] get_search_path: 37
Dez 23 14:18:52 mkg-framework .cinnamon-wrapp[2112]: JS LOG: [LookingGlass/info] [
                                                         '/nix/store/7n2i3wcfavjhc6zdh6n80bqx4sm30ybj-cjs-6.0.0/lib/cjs/girepository-1.0',
                                                         '/nix/store/5k6v8850m7mdpgy4afnbdv4jwnaz934i-muffin-6.0.0/lib/muffin',
                                                         '/nix/store/znvzplxw1w9yq6i9z4vsyxyb146hcgcv-cinnamon-common-6.0.2/lib',
                                                         '/nix/store/lq2ancrkpg1v4bjq4g1q6zqp81iwxpdj-gobject-introspection-wrapped-1.78.1/lib/girepository-1.0',
                                                         '/nix/store/nvxripmvr79xy3qxy9m88nv0jsgp8m58-at-spi2-core-2.50.0/lib/girepository-1.0',
                                                         '/nix/store/r1jah6fzcscqpwlvv6rj5zr2dzf961iy-gdk-pixbuf-2.42.10/lib/girepository-1.0',
                                                         '/nix/store/nkkdfnrkwrfgs3rpm1ln0pc96ff4n4gk-gsettings-desktop-schemas-45.0/lib/girepository-1.0',
                                                         '/nix/store/xsyfa26fpspw4jr2h5l0fsxl811djbdc-harfbuzz-7.3.0/lib/girepository-1.0',
                                                         '/nix/store/xrr20s0ivpdwybs9532b3hckn2j9ls7k-pango-1.51.0/lib/girepository-1.0',
                                                         '/nix/store/b58rkvfpkhw66jj6njc5d5xw6hyywfly-gtk+3-3.24.38/lib/girepository-1.0',
                                                         '/nix/store/z2bfc9frkn6izdps38v0kmsyfxvkmm25-librsvg-2.57.0/lib/girepository-1.0',
                                                         '/nix/store/k624agha4kqgfmzba47aad7i3j48k1vl-gobject-introspection-1.78.1/lib/girepository-1.0',
                                                         '/nix/store/y8l5pn1pgkxs6fncw85b93365k8q0bbb-cinnamon-desktop-6.0.0/lib/girepository-1.0',
                                                         '/nix/store/29ml7jdm0324zkfl04vfvn20zqiiw12l-cinnamon-menus-6.0.0/lib/girepository-1.0',
                                                         '/nix/store/nbni0j1k2f7794182wy3drj4qzdd15y7-libical-3.0.17/lib/girepository-1.0',
                                                         '/nix/store/g4pqgla9r9m25naimxvmw9kvgl9y8jhz-libsoup-3.4.4/lib/girepository-1.0',
                                                         '/nix/store/4z62j430bf29x98pp4r81bld988w1y4q-json-glib-1.8.0/lib/girepository-1.0',
                                                         '/nix/store/xwkrqs5s2y8dq208a7181jc0rxwzrqc8-evolution-data-server-3.50.2/lib/girepository-1.0',
                                                         '/nix/store/pd7013npwaxvm1y87p6pdpm1c6n9rljz-gsound-1.0.3/lib/girepository-1.0',
                                                         '/nix/store/nx91gkbdyrs263v2k1gr0zqbm73fs3kz-graphene-1.10.8/lib/girepository-1.0',
                                                         '/nix/store/y9ns0k3rs1zm16nqxp9n93hs8z8m6bx1-networkmanager-1.44.2/lib/girepository-1.0',
                                                         '/nix/store/xjdgbspp576w02sfdbdy3y19pp64kjin-polkit-123/lib/girepository-1.0',
                                                         '/nix/store/lx47yv9wiqi44l2skm2qnf4dnc7cwlhh-libxklavier-5.4/lib/girepository-1.0',
                                                         '/nix/store/w4y17hjnf6vy15spc7d33pr3w7gicdyv-libgnomekbd-3.28.1/lib/girepository-1.0',
                                                         '/nix/store/m8dqp16r4h8dbllks9dqq7wf2xs0aac5-gstreamer-1.22.7/lib/girepository-1.0',
                                                         '/nix/store/9d5rrl0dysfnhf5xjb4ny7mxai2smah3-caribou-0.4.21/lib/girepository-1.0',
                                                         '/nix/store/43syrh9gs5i154q312dcnndzfzhhyy2d-libgee-0.20.6/lib/girepository-1.0',
                                                         '/nix/store/8jajf6ckmry1a14f14xiyz9a06z1p2rp-keybinder3-0.3.2/lib/girepository-1.0',
                                                         '/nix/store/wqgd6f8nza0a84hrzv03mickgk611qhf-upower-1.90.2/lib/girepository-1.0',
                                                         '/nix/store/v2sm0cax2jnhvlhi1jspx93y4fs6ws9s-xapp-2.8.1/lib/girepository-1.0',
                                                         '/nix/store/w0acrvy2qh7yj7gm907ii83s5hf3gpgk-timezonemap-0.4.5.1/lib/girepository-1.0',
                                                         '/nix/store/wlxn8iqajc0qipf6fp8g7ciwp6fmiy9g-nemo-6.0.1/lib/girepository-1.0',
                                                         '/nix/store/6s28p6ws3s4s0yyzn0n44c1fy5jnrvwl-libnotify-0.8.3/lib/girepository-1.0',
                                                         '/nix/store/cbhx5q20qli7jqk5jdmzaf3hj4v3d8fn-accountsservice-23.13.9/lib/girepository-1.0',
                                                         '/nix/store/v5ffglf02146s6w0fiq0pp60m4q3yp2a-libnma-1.10.6/lib/girepository-1.0',
                                                         '/nix/store/8f98nzyryhy537syyxkqgjcl4libh0aa-gnome-online-accounts-3.48.0/lib/girepository-1.0',
                                                         '/nix/store/k624agha4kqgfmzba47aad7i3j48k1vl-gobject-introspection-1.78.1/lib/girepository-1.0',
                                                     ]
Dez 23 14:18:52 mkg-framework .cinnamon-wrapp[2112]: JS LOG: [LookingGlass/info] LD_LIBRARY_PATH: 1
Dez 23 14:18:52 mkg-framework .cinnamon-wrapp[2112]: JS LOG: [LookingGlass/info] [
                                                         '/etc/sane-libs',
                                                     ]
Dez 23 14:18:52 mkg-framework .cinnamon-wrapp[2112]: JS LOG: [LookingGlass/info] GI_TYPELIB_PATH: 33
Dez 23 14:18:52 mkg-framework .cinnamon-wrapp[2112]: JS LOG: [LookingGlass/info] [
                                                         '/nix/store/lq2ancrkpg1v4bjq4g1q6zqp81iwxpdj-gobject-introspection-wrapped-1.78.1/lib/girepository-1.0',
                                                         '/nix/store/nvxripmvr79xy3qxy9m88nv0jsgp8m58-at-spi2-core-2.50.0/lib/girepository-1.0',
                                                         '/nix/store/r1jah6fzcscqpwlvv6rj5zr2dzf961iy-gdk-pixbuf-2.42.10/lib/girepository-1.0',
                                                         '/nix/store/nkkdfnrkwrfgs3rpm1ln0pc96ff4n4gk-gsettings-desktop-schemas-45.0/lib/girepository-1.0',
                                                         '/nix/store/xsyfa26fpspw4jr2h5l0fsxl811djbdc-harfbuzz-7.3.0/lib/girepository-1.0',
                                                         '/nix/store/xrr20s0ivpdwybs9532b3hckn2j9ls7k-pango-1.51.0/lib/girepository-1.0',
                                                         '/nix/store/b58rkvfpkhw66jj6njc5d5xw6hyywfly-gtk+3-3.24.38/lib/girepository-1.0',
                                                         '/nix/store/z2bfc9frkn6izdps38v0kmsyfxvkmm25-librsvg-2.57.0/lib/girepository-1.0',
                                                         '/nix/store/k624agha4kqgfmzba47aad7i3j48k1vl-gobject-introspection-1.78.1/lib/girepository-1.0',
                                                         '/nix/store/y8l5pn1pgkxs6fncw85b93365k8q0bbb-cinnamon-desktop-6.0.0/lib/girepository-1.0',
                                                         '/nix/store/29ml7jdm0324zkfl04vfvn20zqiiw12l-cinnamon-menus-6.0.0/lib/girepository-1.0',
                                                         '/nix/store/nbni0j1k2f7794182wy3drj4qzdd15y7-libical-3.0.17/lib/girepository-1.0',
                                                         '/nix/store/g4pqgla9r9m25naimxvmw9kvgl9y8jhz-libsoup-3.4.4/lib/girepository-1.0',
                                                         '/nix/store/4z62j430bf29x98pp4r81bld988w1y4q-json-glib-1.8.0/lib/girepository-1.0',
                                                         '/nix/store/xwkrqs5s2y8dq208a7181jc0rxwzrqc8-evolution-data-server-3.50.2/lib/girepository-1.0',
                                                         '/nix/store/pd7013npwaxvm1y87p6pdpm1c6n9rljz-gsound-1.0.3/lib/girepository-1.0',
                                                         '/nix/store/nx91gkbdyrs263v2k1gr0zqbm73fs3kz-graphene-1.10.8/lib/girepository-1.0',
                                                         '/nix/store/y9ns0k3rs1zm16nqxp9n93hs8z8m6bx1-networkmanager-1.44.2/lib/girepository-1.0',
                                                         '/nix/store/xjdgbspp576w02sfdbdy3y19pp64kjin-polkit-123/lib/girepository-1.0',
                                                         '/nix/store/lx47yv9wiqi44l2skm2qnf4dnc7cwlhh-libxklavier-5.4/lib/girepository-1.0',
                                                         '/nix/store/w4y17hjnf6vy15spc7d33pr3w7gicdyv-libgnomekbd-3.28.1/lib/girepository-1.0',
                                                         '/nix/store/m8dqp16r4h8dbllks9dqq7wf2xs0aac5-gstreamer-1.22.7/lib/girepository-1.0',
                                                         '/nix/store/9d5rrl0dysfnhf5xjb4ny7mxai2smah3-caribou-0.4.21/lib/girepository-1.0',
                                                         '/nix/store/43syrh9gs5i154q312dcnndzfzhhyy2d-libgee-0.20.6/lib/girepository-1.0',
                                                         '/nix/store/8jajf6ckmry1a14f14xiyz9a06z1p2rp-keybinder3-0.3.2/lib/girepository-1.0',
                                                         '/nix/store/wqgd6f8nza0a84hrzv03mickgk611qhf-upower-1.90.2/lib/girepository-1.0',
                                                         '/nix/store/v2sm0cax2jnhvlhi1jspx93y4fs6ws9s-xapp-2.8.1/lib/girepository-1.0',
                                                         '/nix/store/w0acrvy2qh7yj7gm907ii83s5hf3gpgk-timezonemap-0.4.5.1/lib/girepository-1.0',
                                                         '/nix/store/wlxn8iqajc0qipf6fp8g7ciwp6fmiy9g-nemo-6.0.1/lib/girepository-1.0',
                                                         '/nix/store/6s28p6ws3s4s0yyzn0n44c1fy5jnrvwl-libnotify-0.8.3/lib/girepository-1.0',
                                                         '/nix/store/cbhx5q20qli7jqk5jdmzaf3hj4v3d8fn-accountsservice-23.13.9/lib/girepository-1.0',
                                                         '/nix/store/v5ffglf02146s6w0fiq0pp60m4q3yp2a-libnma-1.10.6/lib/girepository-1.0',
                                                         '/nix/store/8f98nzyryhy537syyxkqgjcl4libh0aa-gnome-online-accounts-3.48.0/lib/girepository-1.0',
                                                     ]
Dez 23 14:18:52 mkg-framework .cinnamon-wrapp[2112]: JS LOG: [LookingGlass/info] SHELL
Dez 23 14:18:52 mkg-framework .cinnamon-wrapp[2112]: JS LOG: [LookingGlass/info] /run/current-system/sw/bin/bash
Dez 23 14:18:52 mkg-framework .cinnamon-wrapp[2112]: JS LOG: [LookingGlass/info] Loaded applet gpaste-reloaded@feuerfuchs.eu in 96 ms
```

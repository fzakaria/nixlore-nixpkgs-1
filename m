From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] airstrike, cpuminer, epm, farbfeld and 10 more: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 16:57:28 +0000
Message-ID: <600690.c7627958964@nixpkgs.nixlore.dev>
In-Reply-To: <600690@nixpkgs.nixlore.dev>
References: <600690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600690#issuecomment-7627958964
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600690`
Commit: [`bc733a23443a122d2fcd020a7dc9c74e097e8fc5`](https://github.com/NixOS/nixpkgs/commit/bc733a23443a122d2fcd020a7dc9c74e097e8fc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc733a23443a122d2fcd020a7dc9c74e097e8fc5..pull/600690/head))
Merge: [`2cf7559d12a38d5de78a3bef5616759e907157ce`](https://github.com/NixOS/nixpkgs/commit/2cf7559d12a38d5de78a3bef5616759e907157ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48791083182/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dmvqprxyhjihi3gnsnzaxiwbnzfc5h4h-hid-fanatecff-0.2.3 \
  /nix/store/sqfpgh1mxz6cbcgsy9dlsnhd88a4bwll-spin-6.5.2 \
  /nix/store/r106anxygvxns0wybf87kdfry02yfz0h-fswatch-1.22.0 \
  /nix/store/rx2xj0i96xrwacd1y62iiwbjvca11lcq-pngnq-1.1 \
  /nix/store/w9xkls92l7qks07mzhysl4fbf84vb665-ocrad-0.29 \
  /nix/store/nf4433g0m5180ghkk87nmw1j2xihz8ly-global-6.6.14 \
  /nix/store/syj33dn51925132sh3w2r4g3092v123g-gnet-2.0.8 \
  /nix/store/zz9k9jwk5lszbs2q8ywxhg98q05p6hv5-hid-fanatecff-0.2.3 \
  /nix/store/aa0xmicrkxsw7qz8xfrcrw1x54qm9bkx-groovy-6.0.0 \
  /nix/store/vbxxg8xlszn7bn23hzcabiv2w1vy43rf-linuxconsoletools-1.8.1 \
  /nix/store/fr9pjvcz4k425rxz69n2lkqvv2m7s9pf-hid-fanatecff-0.2.3 \
  /nix/store/dravrx2g4hka7sjlvsd96g1ma62ijd4n-hid-fanatecff-0.2.3 \
  /nix/store/xlll2ynq3yhlmllm43shvrmbh2l0sn91-cpuminer-2.5.1 \
  /nix/store/9l8q3vdsjh4md5a1aqa2zam352pan9xx-git-sync-0-unstable-2025-09-10 \
  /nix/store/8irqxisznf6gx2xqg0v37imy3rzgfdhk-hid-fanatecff-0.2.3 \
  /nix/store/98ilfs8s1zxccly8ykb7kxwq3ndfl796-hid-fanatecff-0.2.3 \
  /nix/store/68n09zdjvyaqwn7myf2rsw27n09d61ma-hid-fanatecff-0.2.3 \
  /nix/store/5s5a21s4i00v1jjsmsqp76wpa9d7y58a-airstrike-pre6a \
  /nix/store/mv7j75an9linf3h911jq8xq5d1v6bkpb-epm-5.0.0 \
  /nix/store/x7b4viglxmfp9y7y9f5iqi251c1g3v6s-findbugs-3.0.1 \
  /nix/store/wwp16b9arah0hfbfnc8cmmbna95wfqc7-gradle-native-platform-0.22-milestone-28 \
  /nix/store/8ciwd6apwmcw6ddby3xssahankfi3963-oversteer-0.8.3 \
  /nix/store/jqcd2ah8yax2d6ayd8m66pljqpwakfd0-farbfeld-4 \
  /nix/store/g2kzs1frf3gm4l5bj3qcrz7rm1mm1h5g-libaudclient-3.5-rc2 \
  /nix/store/jsxk201jbf7xh92ngpz4bkm4aj893zs0-hid-fanatecff-0.2.3 \
  /nix/store/51skqzq6fy9hk3gmx3ziq9nypygy7n0z-sent-1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rnpzhq8lzvcv4f5v9zhb7bc065ih68ca-hid-fanatecff-0.2.3 \
  /nix/store/qnr1qfx1jbvn6ifr9shr1l5kssdj2jfg-hid-fanatecff-0.2.3 \
  /nix/store/039y11bc6kffpp7jvxiky25dd0b0gxh3-spin-6.5.2 \
  /nix/store/y89x86pr00i99z3zzy4zqlsmpsnw0aji-gradle-native-platform-0.22-milestone-28 \
  /nix/store/alywkry8ir705j000f7gx7caq75pnwcy-groovy-6.0.0 \
  /nix/store/g0n0xpbn3914n870jp3zlzk39rynpk80-hid-fanatecff-0.2.3 \
  /nix/store/h3rhdsxxsq4cz7l5smh0lc78nsz8wb0b-hid-fanatecff-0.2.3 \
  /nix/store/7dc9621vsb1gxq99rhn331xfc0iqi6y2-epm-5.0.0 \
  /nix/store/81c93xmsv177yphpbbx4vvg5a7b1plyq-global-6.6.14 \
  /nix/store/984cc790ybs6gzr9j43v95w22xp3mqh6-fswatch-1.22.0 \
  /nix/store/xmvhd6x28adz8vs98rq56l3aiv9qynxa-hid-fanatecff-0.2.3 \
  /nix/store/kgq25qn423ifk3l47mvqgrd7qqjvv159-findbugs-3.0.1 \
  /nix/store/f06pmppff57hz9bx8v8lz2a3xsfx9ayd-libaudclient-3.5-rc2 \
  /nix/store/67prpgh47v5fcs3qdkkahj3pmv7d9q72-airstrike-pre6a \
  /nix/store/ip9b2d9d978ilzmdjkaa10chq0kfgm5c-gnet-2.0.8 \
  /nix/store/pq2bcbq5xi35wbi4imjf4lvsxykax18k-git-sync-0-unstable-2025-09-10 \
  /nix/store/lgflzgkfgfhvidamxc543b3wvwbn8s49-sent-1 \
  /nix/store/3hj1krs6ln18lbf7lzxkniiszxb1w18c-oversteer-0.8.3 \
  /nix/store/jsrrc7i03498y32ic91bidvbn2b546q6-cpuminer-2.5.1 \
  /nix/store/b45sh38k0l4ibzf97z5y1wk0linwspin-linuxconsoletools-1.8.1 \
  /nix/store/nfrd8aplzzrccdk7kjh43a6v15dm9cxv-ocrad-0.29 \
  /nix/store/7a9qijw99c0kl05hf7fl0v0pmp3hw0sn-farbfeld-4 \
  /nix/store/fpbribhrsn3477i209r4p7k2kjkh8rcf-pngnq-1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/681ylsbqxaq1r83568qn8zn1jjriy9aw-findbugs-3.0.1 \
  /nix/store/pj6hr0j6x0vgpl06dr5zijv99iqsb6vw-spin-6.5.2 \
  /nix/store/x3ad4xl3l1nbhxzllgm40k3a77cxbwd2-groovy-6.0.0 \
  /nix/store/h00q3441xf7ihdgw40jqbmy89qdrr35l-global-6.6.14 \
  /nix/store/4f6gkcywqhy9gqqp52y97dgdw4sijsrl-libaudclient-3.5-rc2 \
  /nix/store/5qqn6fyjd90s0hqjfgq56yy58r474sff-ocrad-0.29 \
  /nix/store/y9rgiavay81v8wzvk6qi5jmyhh7r058h-farbfeld-4 \
  /nix/store/h41bl7lgpwg21gw6sgzpi8rq4ic76fk9-fswatch-1.22.0 \
  /nix/store/lwsvcwpkc1wcaszc2vm6pnxif28z5b46-cpuminer-2.5.1 \
  /nix/store/lf2z1vyn2g4hi11xp3yi3qbagdriavvg-sent-1 \
  /nix/store/m7g0s78dkprvjc0miar0i292paqhkjyb-epm-5.0.0 \
  /nix/store/b2cafb93w6rvmpv0hicyy8d2i85l5189-git-sync-0-unstable-2025-09-10
```
---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

- cpuminer
- farbfeld
- findbugs
- fswatch
- git-sync
- epm
- gnet
- gradle-native-platform
- groovy
- libaudclient
- global
- linuxConsoleTools
- linuxKernel.packages.linux_6_1.hid-fanatecff
- linuxPackages.hid-fanatecff (linuxKernel.packages.linux_6_18.hid-fanatecff)
- linuxKernel.packages.linux_6_12.hid-fanatecff
- linuxKernel.packages.linux_6_6.hid-fanatecff
- airstrike
- linuxPackages_latest.hid-fanatecff (linuxKernel.packages.linux_7_3.hid-fanatecff)
- linuxPackages_xanmod.hid-fanatecff (linuxKernel.packages.linux_xanmod.hid-fanatecff)
- linuxPackages_xanmod_stable.hid-fanatecff (linuxKernel.packages.linux_xanmod_stable.hid-fanatecff, linuxPackages_xanmod_latest.hid-fanatecff)
- linuxPackages_zen.hid-fanatecff (linuxKernel.packages.linux_zen.hid-fanatecff)
- ocrad
- sent
- spin
- pngnq
- oversteer

---
### `aarch64-linux`

  :white_check_mark: 23 packages built:

- cpuminer
- farbfeld
- findbugs
- fswatch
- git-sync
- epm
- gnet
- gradle-native-platform
- groovy
- libaudclient
- global
- linuxConsoleTools
- linuxKernel.packages.linux_6_1.hid-fanatecff
- airstrike
- linuxKernel.packages.linux_6_6.hid-fanatecff
- linuxPackages.hid-fanatecff (linuxKernel.packages.linux_6_18.hid-fanatecff)
- linuxPackages_latest.hid-fanatecff (linuxKernel.packages.linux_7_3.hid-fanatecff)
- ocrad
- pngnq
- sent
- spin
- linuxKernel.packages.linux_6_12.hid-fanatecff
- oversteer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- cpuminer
- epm
- farbfeld
- findbugs
- fswatch
- git-sync
- global
- groovy
- libaudclient
- ocrad
- sent
- spin

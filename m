From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.databricks-sdk: 0.53.0 -> 0.55.0
Date: Wed, 28 May 2025 04:08:42 +0000
Message-ID: <411579.c2914843127@nixpkgs.nixlore.dev>
In-Reply-To: <411579@nixpkgs.nixlore.dev>
References: <411579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411579#issuecomment-2914843127
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411579`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15289350409

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411579-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wxqvs9rg28kcclk574yka5h1dfrlzcg8-dbx-0.8.19 \
  /nix/store/ad2w41b45xqi553jfnjmq1x6jf6p3is5-dbx-0.8.19-dist \
  /nix/store/6xcn1sadahh7pfpgfn03n558h93x6kq5-python3.12-mlflow-2.20.3 \
  /nix/store/yd35cnxnwncc80pciaxvq898dsdvcg32-python3.12-mlflow-2.20.3-dist \
  /nix/store/cm0kb25gnfdrkkabvcc516ns0k6iiga1-python3.12-databricks-sdk-0.55.0 \
  /nix/store/kvnwqwq16n9jwhalgs49m8yx310sx6c5-python3.12-databricks-sdk-0.55.0-dist \
  /nix/store/rsdrrfg3mzk5dbwjwxza9lgln6rwdsad-python3.12-mlflow-2.20.3 \
  /nix/store/wbmw6zzinz8rd5wba9sv7psr2i57sh9v-python3.12-mlflow-2.20.3-dist \
  /nix/store/flmb2qs0naqfwpw92fmjm5xmsb3fpnpz-python3.12-mmcv-2.2.0 \
  /nix/store/jps7grj292axyp2n6hphhjy8pvi154fb-python3.12-mmcv-2.2.0-dist \
  /nix/store/yb7n15sga1xwpzn64q8hbf0vwx99wlnp-python3.12-mmengine-0.10.7 \
  /nix/store/hjxkw945ig6wirfd93pcdy0lz9s4ma2j-python3.12-mmengine-0.10.7-dist \
  /nix/store/yhr3z9xhzssizrihnl9qx765qxkvvh53-python3.12-sagemaker-mlflow-0.1.0 \
  /nix/store/5i30qwk4ysxy83nlic6l9dh7x0663zmq-python3.12-sagemaker-mlflow-0.1.0-dist \
  /nix/store/1baxbfis9f97mi31gcqxbf8bz86bb4z2-python3.13-databricks-sdk-0.55.0 \
  /nix/store/8q6vd37032jrdrdn1dnk26gfrra1ssrv-python3.13-databricks-sdk-0.55.0-dist \
  /nix/store/xcg3904z37sfrq71lmqapc4gzk4c57fw-python3.13-mlflow-2.20.3 \
  /nix/store/0ap97pr49sgkx14z1f54wqrgpw9sidyq-python3.13-mlflow-2.20.3-dist \
  /nix/store/6n58fpd7r20v23i2fsbcr6nwmvxjfz7k-python3.13-sagemaker-mlflow-0.1.0 \
  /nix/store/b519gf1lnvsvrl105f4jyjsjs5f1xvkv-python3.13-sagemaker-mlflow-0.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-411579-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/w9wbyk5i3zvj0vsg7zh30cc9n2w5v040-dbx-0.8.19 \
  /nix/store/ivf9kvnvq9a6i0x4bm7vm37fl6sijj1l-dbx-0.8.19-dist \
  /nix/store/smxal3gvjlviw4aybf5cqj4h6242p7cr-python3.12-mlflow-2.20.3 \
  /nix/store/f3iziwvcdsxj4aqzmlwmf6zhr65afy3b-python3.12-mlflow-2.20.3-dist \
  /nix/store/vxxszn75c5msv627srxjzjfq34aigpwn-python3.12-databricks-sdk-0.55.0 \
  /nix/store/n7f1r3kjpjd4bzv4lfc8vd9ayg1ljk2b-python3.12-databricks-sdk-0.55.0-dist \
  /nix/store/ay0dm9k39dy5s8slvj0pjg7jm7kwc07z-python3.12-mlflow-2.20.3 \
  /nix/store/hln71506giz0519wia1zva7xdki27h21-python3.12-mlflow-2.20.3-dist \
  /nix/store/0hzvlj98k61mncj1jwpncdjnddvymgn4-python3.12-mmcv-2.2.0 \
  /nix/store/5b5g3wvi1i19p6dxmhnlbg44sdadrg0y-python3.12-mmcv-2.2.0-dist \
  /nix/store/7m6wp8hz6c5z5h4d42jvqg9ggsmsni4c-python3.12-mmengine-0.10.7 \
  /nix/store/bvrmrni4npcb0l5k945qzpzd7kj1m685-python3.12-mmengine-0.10.7-dist \
  /nix/store/pfa2g7an03kslq3s7r89m9kp8fjb4hcx-python3.12-sagemaker-mlflow-0.1.0 \
  /nix/store/skyl0p95527m7x6kgqi5n958jgcqasjz-python3.12-sagemaker-mlflow-0.1.0-dist \
  /nix/store/jdcamhpqpsvr1c1m630km201mhhqdgbc-python3.13-databricks-sdk-0.55.0 \
  /nix/store/aqrvvnd6gik0dy5dz40iiajyabz6sx55-python3.13-databricks-sdk-0.55.0-dist \
  /nix/store/8bp4ibnzdjnymv94r75iy0c60a77pqzz-python3.13-mlflow-2.20.3 \
  /nix/store/j0q4658kcl1f6bi5s7jm5ffwmdlbnm81-python3.13-mlflow-2.20.3-dist \
  /nix/store/7g2n0v33giq1swc48jicjkh810vd0mc3-python3.13-sagemaker-mlflow-0.1.0 \
  /nix/store/3gjmpwkvsyxdpc0fsvs86zi1xzf9lgiy-python3.13-sagemaker-mlflow-0.1.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411579-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/d025ih5272ixkxng8qq8kpsda1yl27z7-python3.12-mlflow-2.20.3 \
  /nix/store/xbxxhfk33v7h42vv5hngjbdz673h9xlh-python3.12-mlflow-2.20.3-dist \
  /nix/store/fng67zcb2zcxbqvhfmqizm6n9aww9vfl-python3.12-databricks-sdk-0.55.0 \
  /nix/store/5h7ir6jqyn2kd8ad6wf6pml1yz3n6p8x-python3.12-databricks-sdk-0.55.0-dist \
  /nix/store/56zb0k9n15j3jfk6wrri0xq7kzpbk3zf-python3.12-mlflow-2.20.3 \
  /nix/store/pwms42027g5ha5xcc1cvir7dzp5vzism-python3.12-mlflow-2.20.3-dist \
  /nix/store/knh6i7a3js6fmq70q568b0p8dlkkq8lg-python3.12-sagemaker-mlflow-0.1.0 \
  /nix/store/qljajyybd13m2k460jdafas71zd13g94-python3.12-sagemaker-mlflow-0.1.0-dist \
  /nix/store/737fi24spxzya5kvdpch20jmvlb1m5pr-python3.13-databricks-sdk-0.55.0 \
  /nix/store/59g394cbd27hxh97vhxw2ac85nrmqyyb-python3.13-databricks-sdk-0.55.0-dist \
  /nix/store/3pmnpv97dlk8r5j4qign8q8zivq2q9rx-python3.13-mlflow-2.20.3 \
  /nix/store/skrr0pgx06xw47vkw9k8zl3frlahn70d-python3.13-mlflow-2.20.3-dist \
  /nix/store/36qgf14h82h6i775gyxa8nghh5g9hily-python3.13-sagemaker-mlflow-0.1.0 \
  /nix/store/wpwn24wn7jvc64qy2mibcs5xmg5rlzgw-python3.13-sagemaker-mlflow-0.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-411579-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/n8ilbrihwgbkcbrai5p01yjq8jcqfw2d-python3.12-mlflow-2.20.3 \
  /nix/store/2r5vl202vmss4ksj3x7n9vzpg66f4pj9-python3.12-mlflow-2.20.3-dist \
  /nix/store/ydbp8pqaq98zb5bwc0jg0rhixx7gmddh-python3.12-databricks-sdk-0.55.0 \
  /nix/store/y25fir1hhhv0a24gyshy67zrqv8sgrki-python3.12-databricks-sdk-0.55.0-dist \
  /nix/store/rhfcczyivf2ig7pwnwisrz5gmqz2j35k-python3.12-mlflow-2.20.3 \
  /nix/store/6pjdvcd33w96bjrg9y1x5nn351nwx89i-python3.12-mlflow-2.20.3-dist \
  /nix/store/d1w1vvcckbb88s1930nxmxnlszhf9gq7-python3.12-sagemaker-mlflow-0.1.0 \
  /nix/store/s1dcvnivplmw37bb3bqxa5hhjc62p2nk-python3.12-sagemaker-mlflow-0.1.0-dist \
  /nix/store/lyd40208zpx1hpgvlvg46i9irq4y3c31-python3.13-databricks-sdk-0.55.0 \
  /nix/store/jad9ximaj10hg4djlim2lzfk22kf1vzq-python3.13-databricks-sdk-0.55.0-dist \
  /nix/store/axxjlz63bp7rm1p5ps2p3cr3p7wqy0l1-python3.13-mlflow-2.20.3 \
  /nix/store/sgn4i25hny8hr1ndzc15inddfr3k7y5v-python3.13-mlflow-2.20.3-dist \
  /nix/store/w26zsi2nzykqbmp4yl0l2vk3d6c7vbrm-python3.13-sagemaker-mlflow-0.1.0 \
  /nix/store/3ynkmrsswkgsli8616mif6vz8c0dyam6-python3.13-sagemaker-mlflow-0.1.0-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 20 packages built:

- dbx
- dbx.dist
- mlflow-server
- mlflow-server.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 20 packages built:

- dbx
- dbx.dist
- mlflow-server
- mlflow-server.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist

  :x: 2 packages failed to build:

- dbx
- dbx.dist

  :white_check_mark: 14 packages built:

- mlflow-server
- mlflow-server.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist

  :x: 2 packages failed to build:

- dbx
- dbx.dist

  :white_check_mark: 14 packages built:

- mlflow-server
- mlflow-server.dist
- python312Packages.databricks-sdk
- python312Packages.databricks-sdk.dist
- python312Packages.mlflow
- python312Packages.mlflow.dist
- python312Packages.sagemaker-mlflow
- python312Packages.sagemaker-mlflow.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist

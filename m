From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager{applet,-strongswan}, pulseaudio-module-xrdp: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 06:01:36 +0000
Message-ID: <600995.c7645917783@nixpkgs.nixlore.dev>
In-Reply-To: <600995@nixpkgs.nixlore.dev>
References: <600995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600995#issuecomment-7645917783
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600995`
Commit: [`5c740d638118ff1df9adbdab9d7f1e192e072ee6`](https://github.com/NixOS/nixpkgs/commit/5c740d638118ff1df9adbdab9d7f1e192e072ee6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c740d638118ff1df9adbdab9d7f1e192e072ee6..pull/600995/head))
Merge: [`a7afb746cb8ac437be3bbe5f6eb950901b65d85f`](https://github.com/NixOS/nixpkgs/commit/a7afb746cb8ac437be3bbe5f6eb950901b65d85f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48871729361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6sxw6ai92yvpa61hagcd4f5yrr42amaf-elementary-greeter-8.1.2-unstable-2025-01-12 \
  /nix/store/54vnnl15bacwn95a7kgvlp9lys6x6niv-switchboard-with-plugs-8.0.3 \
  /nix/store/1r67frp2v5fnvf659n4af3y7i7wm0gvx-budgie-control-center-2.1.3 \
  /nix/store/x3x5nxp2q7kfc35hqr9q34ji71yd8jjk-budgie-control-center-2.1.3-debug \
  /nix/store/s3w6dl500ggwsan4g57552525dynl1wz-phrog-0.53.0 \
  /nix/store/64hxwnfx6psv2jc00ny7hmr7fixidd3j-wingpanel-applications-menu-8.0.4 \
  /nix/store/zrfaja8imc3s68ad2zlgjfmbjmwsalb2-phosh-0.59.0 \
  /nix/store/fl4cyfpz966rvikfrrlxpk926vzp8kvz-gnome-control-center-51.1 \
  /nix/store/f7kwcs02q6436z2rp1aflf8dfvfbwzyq-switchboard-plug-network-8.2.0 \
  /nix/store/da1bmcpnc8fl9lgb1vdgr3v11ig7ys8y-gnome-control-center-51.1-debug \
  /nix/store/fv7a5ygdpffnmqjsjr791m7d3ziwfiy9-network-manager-applet-1.36.0-man \
  /nix/store/svgfqv1szpgyncyr0b0ysyvjqmxkyjkr-NetworkManager-strongswan-1.6.5 \
  /nix/store/wi7qfwxwazgiq882plpgck6spyj6jqc8-phosh-mobile-settings-0.59.0 \
  /nix/store/4xh8wdi3v4lbyb0akc6kfchc4ls15asg-pulseaudio-module-xrdp-0.8 \
  /nix/store/h48q4dgi75cz3hzfbnxrhlz2xgx457nz-wingpanel-with-indicators-8.0.4 \
  /nix/store/mhgsl2vix5c7kx02rwraqfshzbhgnbjf-network-manager-applet-1.36.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/96yfb2zkmf0vagyvwsqdhsgk5m3pgsw0-NetworkManager-strongswan-1.6.5 \
  /nix/store/flhfyq7q61z16zj9z9lsj76wr5sbhnqc-phosh-0.59.0 \
  /nix/store/ljasxpzd4ic1qy5y014cbki5a6przkjb-budgie-control-center-2.1.3-debug \
  /nix/store/xrj36ihm2p1jf8wv2lyidcr1sz062p7w-wingpanel-applications-menu-8.0.4 \
  /nix/store/36yb0d46y3b7ly2ybd0mhrqlhfvl9yig-budgie-control-center-2.1.3 \
  /nix/store/rzffjn1jxnlcdzrhh0imd91wkr8a9abv-network-manager-applet-1.36.0 \
  /nix/store/v769ii1gvvwvm561r2f4cw9187gx6sam-pulseaudio-module-xrdp-0.8 \
  /nix/store/pl2i636ag1g650hq0d7f9gpvfw3sac2l-wingpanel-with-indicators-8.0.4 \
  /nix/store/4pmzqbhrmfbjhch2dpc5niwp1cw2ydng-gnome-control-center-51.1-debug \
  /nix/store/phafi9xj0hfpaak87qbkvvbrkca3sckg-phosh-mobile-settings-0.59.0 \
  /nix/store/c5b8grdgi5j8403c57cr6xw0g2fyd03z-gnome-control-center-51.1 \
  /nix/store/i2p9nqvhzcdvc6sk7n5i7mwpzv3pp614-elementary-greeter-8.1.2-unstable-2025-01-12 \
  /nix/store/j9p5jdz02fcls2qq12bw8n9jj32axqaz-phrog-0.53.0 \
  /nix/store/wgycg2chg1k1cwq9fq4dcygg8n5h6xlv-switchboard-plug-network-8.2.0 \
  /nix/store/vigkp1fh8y65gcg9pr1230m2pf8dvzsl-switchboard-with-plugs-8.0.3 \
  /nix/store/l8jvzz0gdvjvvx7l27w6nvvk87qyw1xj-network-manager-applet-1.36.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- networkmanager-strongswan
- networkmanagerapplet
- gnome-control-center
- pantheon.switchboard-plug-network
- budgie-control-center
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pantheon.elementary-greeter
- phosh
- pulseaudio-module-xrdp
- phrog
- phosh-mobile-settings

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- networkmanager-strongswan
- networkmanagerapplet
- gnome-control-center
- pantheon.switchboard-plug-network
- budgie-control-center
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pantheon.elementary-greeter
- phosh-mobile-settings
- pulseaudio-module-xrdp
- phosh
- phrog

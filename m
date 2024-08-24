From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka-comfy: 1.4.0 -> 2.0.0
Date: Sat, 24 Aug 2024 07:24:18 +0000
Message-ID: <336594.r2258442646@nixpkgs.nixlore.dev>
In-Reply-To: <336594@nixpkgs.nixlore.dev>
References: <336594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336594#pullrequestreview-2258442646
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are some build failures:

```
    > Running phase: installPhase
       > install: missing destination file operand after '/nix/store/w2nqwcg430h19c3zdzabmln3gn5ys932-iosevka-comfy-2.0.0/share/fonts/truetype'
       > Try 'install --help' for more information.
       For full logs, run 'nix log /nix/store/xavv0ci4hn33zi12fijnaqf9k24j8flv-iosevka-comfy-2.0.0.drv'.
error: build of '/nix/store/0z3rw84q6x3ybid14zmx7g1iz9xkmj1f-iosevka-comfy-wide-2.0.0.drv', '/nix/store/1ask99crkaig12nw69j26rq2f5s0596c-iosevka-comfy-fixed-2.0.0.drv', '/nix/store/31h1cwrbb7rghd0lpkghv008712qqpky-iosevka-comfy-motion-2.0.0.drv', '/nix/store/4p7xj3fnj0mp0asdf93bf7fsvxf440kw-iosevka-comfy-wide-fixed-2.0.0.drv', '/nix/store/55pck5k81hvcjw9c8dw28h60bj2xfq0q-iosevka-comfy-wide-duo-2.0.0.drv', '/nix/store/5pqylf2wvxfsjvf31pr9j6d0bqz59ifc-iosevka-comfy-motion-duo-2.0.0.drv', '/nix/store/95hn7s84k3npifdimdnin65vn217rasz-iosevka-comfy-motion-fixed-2.0.0.drv', '/nix/store/b95dxr2gc4yx79qqqn4zyb1cgk0ms7gv-iosevka-comfy-wide-motion-duo-2.0.0.drv', '/nix/store/hirq2kg7n3jb4yvnhz3as06qm8ssvvbb-iosevka-comfy-duo-2.0.0.drv', '/nix/store/qw2sbc6byika7n5ys33k29zn998ipvsw-iosevka-comfy-wide-motion-2.0.0.drv', '/nix/store/svzcjshnwblz3x5lpqyswylmsd215v3g-iosevka-comfy-wide-motion-fixed-2.0.0.drv', '/nix/store/xavv0ci4hn33zi12fijnaqf9k24j8flv-iosevka-comfy-2.0.0.drv' failed
```

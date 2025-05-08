From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: seg faults when going into settings
Date: Thu, 08 May 2025 18:59:55 +0000
Message-ID: <405320.c2864006212@nixpkgs.nixlore.dev>
In-Reply-To: <405320@nixpkgs.nixlore.dev>
References: <405320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405320#issuecomment-2864006212
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix derivation show github:nixos/nixpkgs/nixos-unstable#telegram-desktop.unwrapped | grep qtwayland
      "buildInputs": "/nix/store/b1j490fw893a054n940k5r4j06pppxai-qtbase-6.9.0-dev /nix/store/3w3w1bqa7bwscc481w0d24qxdmwfbkp6-qtimageformats-6.9.0-dev /nix/store/6az5411pqaifhp98wy04h3n4hm6cx5n1-qtsvg-6.9.0-dev /nix/store/jqzzn5m9a2zsrrn424i50dpikqm397w0-lz4-1.10.0-dev /nix/store/kh4zv16a6by0b9j4wb5jlzsb7fbs82mz-xxHash-0.8.3 /nix/store/ahn94z9s66frsbw89jz548797psfmb6i-ffmpeg-6.1.2-dev /nix/store/rkww6dfq0wgmj173jjgavn23v2j2avxv-openal-soft-1.24.2 /nix/store/rlqj2yxha0yg2wiy876qyzmz716yjsjp-minizip-1.3.1 /nix/store/1yvc2b8anrpyh73r5dwc9w25zr3yy1vl-libopus-1.5.2-dev /nix/store/7xd49bk4s5r3rdjb8am7qrhd0qyqd8h0-range-v3-0.12.0 /nix/store/px07gmy43llgk3hk59ba4li9v98k19cl-tl-expected-1.1.0 /nix/store/x14hanjnpr1v5mq4m1mcsv8zqx356nsf-rnnoise-0.2 /nix/store/qvvk2q1dqkh6if1ivxvqh2kpwk7j5zss-tg_owt-0-unstable-2024-10-28-dev /nix/store/vzzm6nfyq17y8sihdf83d82x8fn3k4gb-microsoft-gsl-4.0.0 /nix/store/bg195gcjajdbg5vln38ga84di9q6bv30-boost-1.87.0-dev /nix/store/p6aaybarmb49h1wh6b3fqmrma0c9pnlr-ada-3.2.4 /nix/store/83m068npfi97jclcql4b0xy1220c4lh4-protobuf-30.2 /nix/store/337d0a4dmx3hib9bgy507401wxv7qr7f-qtwayland-6.9.0-dev /nix/store/9dd80mspz03f5dgvn25zkwy1758cf4lq-kcoreaddons-6.13.0-dev /nix/store/4zw5a4j58p3ysi12pwkr4k1yy6pfbkc1-alsa-lib-1.2.13-dev /nix/store/sfy7lk9b1g0x5xlx6aj76dn0y7pdc1pq-libpulseaudio-17.0-dev /nix/store/mxszq85630vvkaaq5d2jsx5s5z8s2vq9-hunspell-1.7.2-dev /nix/store/s0clghraqrf2vqmrb639d413fxwmzndy-jemalloc-5.3.0",
      "/nix/store/m0ykwwvs12xq5db8xy4wl7b43wbj04cs-qtwayland-6.9.0.drv": {
```

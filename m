From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cargo-tauri: 1.7.1-unstable-2024-08-16 -> 2.1.0
Date: Thu, 17 Apr 2025 09:34:52 +0000
Message-ID: <346277.c2812323962@nixpkgs.nixlore.dev>
In-Reply-To: <346277@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277#issuecomment-2812323962
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through all consumers of webkitgtk_4_0 in https://github.com/NixOS/nixpkgs/pull/398999

The current tauri v1 list:
```
/nix/store/0vl2aqw0jaxz9zzl5zvbwdlgk8xqvrxa-rquickshare-legacy-0.11.4.drv
/nix/store/189qb6x1afnhq11bgl6v9qhqfba6i7f0-quantframe-1.3.4.drv
/nix/store/3sjp8q7jiirz57knjn0bpfbsfmpjwm0x-cinny-desktop-4.6.0.drv
/nix/store/9f8di9mqqqr0s90b1kq686pxk2n29wyk-pot-3.0.6.drv
/nix/store/9q9bgb46p3dj6n9hzix5nl2448abf5wk-mouse-actions-gui-0.4.5.drv
/nix/store/bip47im0rnl2bk3wbjj6gzxkwg96xqgq-restic-browser-0.3.2.drv
/nix/store/cany9jpcr2i3vi5fm0qif3r9xdyz3gcp-alexandria-0.13.1.drv
/nix/store/fxzw2i8239f8zf9wx7al2cvzw9k5yd9v-insulator2-2.13.2.drv
/nix/store/h99ksdsnvs6kivgqfgkawhgcbv4j9miv-en-croissant-0.11.1.drv
```

Of those, i only really care about `cinny-desktop` and just a little about `en-croissant` (both do have some upstream maintenance). We probably do not want to break cinny on 25.05 so i guess this stays for now.

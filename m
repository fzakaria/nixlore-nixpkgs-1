From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.blosc2: mark broken on darwin platform
Date: Wed, 16 Jul 2025 17:11:53 +0000
Message-ID: <423645.c3079516832@nixpkgs.nixlore.dev>
In-Reply-To: <423645@nixpkgs.nixlore.dev>
References: <423645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423645#issuecomment-3079516832
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hydra-check python312Packages.blosc2 -a aarch64-darwin
Build Status for python312Packages.blosc2.aarch64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.blosc2.aarch64-darwin
✔           python3.12-blosc2-3.5.0  2025-07-15  https://hydra.nixos.org/build/302643764
✖ (Failed)  python3.12-blosc2-3.5.0  2025-07-01  https://hydra.nixos.org/build/301386940
✔           python3.12-blosc2-3.4.0  2025-06-27  https://hydra.nixos.org/build/301248025
✖ (Failed)  python3.12-blosc2-3.4.0  2025-06-22  https://hydra.nixos.org/build/301083335
✔           python3.12-blosc2-3.3.4  2025-06-18  https://hydra.nixos.org/build/300433511
✔           python3.12-blosc2-3.3.4  2025-06-16  https://hydra.nixos.org/build/300258844
✔           python3.12-blosc2-3.3.4  2025-06-14  https://hydra.nixos.org/build/300203964
✔           python3.12-blosc2-3.3.4  2025-06-12  https://hydra.nixos.org/build/300126096
✔           python3.12-blosc2-3.3.4  2025-06-04  https://hydra.nixos.org/build/299170580
✔           python3.12-blosc2-3.3.4  2025-05-31  https://hydra.nixos.org/build/298876264
```
magicly fixed

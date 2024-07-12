From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Ansel] Missing entry in gnome app launcher
Date: Fri, 12 Jul 2024 23:54:10 +0000
Message-ID: <326676.c2226541209@nixpkgs.nixlore.dev>
In-Reply-To: <326676@nixpkgs.nixlore.dev>
References: <326676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326676#issuecomment-2226541209
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The desktop file is broken:

```
Exec=/nix/store/my6w0pxrvqix2prc3afllp5g2pkn2l3r-ansel-0-unstable-2024-06-29//nix/store/my6w0pxrvqix2prc3afllp5g2pkn2l3r-ansel-0-unstable-2024-06-29/bin/ansel %U
TryExec=/nix/store/my6w0pxrvqix2prc3afllp5g2pkn2l3r-ansel-0-unstable-2024-06-29//nix/store/my6w0pxrvqix2prc3afllp5g2pkn2l3r-ansel-0-unstable-2024-06-29/bin/ansel
```

Sounds like the upstream build system is broken – see https://github.com/jtojnar/cmake-snips#assuming-cmake_install_dir-is-relative-path

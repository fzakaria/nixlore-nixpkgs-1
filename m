From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wireshark: 4.2.6 -> 4.4.2
Date: Sat, 30 Nov 2024 23:30:57 +0000
Message-ID: <344914.c2509476785@nixpkgs.nixlore.dev>
In-Reply-To: <344914@nixpkgs.nixlore.dev>
References: <344914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344914#issuecomment-2509476785
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails some tests on a tool depending on pyshark: [nix log of credslayer](https://termbin.com/du4m)
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 344914`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- credslayer
- credslayer.dist

  :white_check_mark: 26 packages built:

- compactor
- dbmonster
- haka
- hfinger
- hfinger.dist
- ostinato
- python311Packages.dissect-cobaltstrike
- python311Packages.dissect-cobaltstrike.dist
- python311Packages.manuf
- python311Packages.manuf.dist
- python311Packages.pyshark
- python311Packages.pyshark.dist
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.manuf
- python312Packages.manuf.dist
- python312Packages.pyshark
- python312Packages.pyshark.dist
- qtwirediff
- termshark
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- wifite2
- wifite2.dist
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)

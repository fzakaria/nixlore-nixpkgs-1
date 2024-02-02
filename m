From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_*-bin: fix libGL
Date: Fri, 02 Feb 2024 21:11:56 +0000
Message-ID: <285883.c1924703232@nixpkgs.nixlore.dev>
In-Reply-To: <285883@nixpkgs.nixlore.dev>
References: <285883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285883#issuecomment-1924703232
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 285883 --extra-nixpkgs-config '{ allowInsecurePredicate = _: true; allowUnfree = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- hyper-haskell

  32 packages built:

- blockbench-electron
- breitbandmessung
- clockify
- electron-bin (electron_26-bin)
- electron-fiddle
- electron_10 (electron_10-bin)
- electron_11 (electron_11-bin)
- electron_12 (electron_12-bin)
- electron_13 (electron_13-bin)
- electron_14 (electron_14-bin)
- electron_15 (electron_15-bin)
- electron_16 (electron_16-bin)
- electron_17 (electron_17-bin)
- electron_18 (electron_18-bin)
- electron_19 (electron_19-bin)
- electron_20 (electron_20-bin)
- electron_21 (electron_21-bin)
- electron_22 (electron_22-bin)
- electron_23 (electron_23-bin)
- electron_24 (electron_24-bin)
- electron_25 (electron_25-bin)
- electron_27-bin
- electron_28-bin
- etcher
- feishin
- indiepass-desktop
- kuro
- obinskit
- obsidian
- passky-desktop
- teleprompter
- whalebird

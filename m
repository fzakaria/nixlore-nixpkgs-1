From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.13.8 -> 3.16.4
Date: Thu, 21 Dec 2023 06:31:16 +0000
Message-ID: <275522.c1865610806@nixpkgs.nixlore.dev>
In-Reply-To: <275522@nixpkgs.nixlore.dev>
References: <275522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275522#issuecomment-1865610806
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275522` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- expidus.file-manager
- firmware-updater
- fluffychat
- intiface-central
- localsend
- yubioath-flutter

  4 packages built:

- flutter
- flutter-unwrapped (flutterPackages.stable)
- flutter-unwrapped.cache (flutterPackages.stable.cache)
- hover

Flutter works for me. But I guess these applications need an update or something.. I'll try to find fixes

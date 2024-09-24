From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus-aircrack: support kernels 6.8-6.11
Date: Tue, 24 Sep 2024 09:51:43 +0000
Message-ID: <340622.c2370808196@nixpkgs.nixlore.dev>
In-Reply-To: <340622@nixpkgs.nixlore.dev>
References: <340622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340622#issuecomment-2370808196
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I was able to build for linux 6.11.
```
❯  nix build github:nixos/nixpkgs/refs/pull/340622/merge#linuxPackages_latest.rtl8188eus-aircrack --impure --print-out-paths 
/nix/store/1grfg2x3kglgy25p5d3d2zs8an9vavbz-rtl8188eus-aircrack-6.11-unstable-2024-09-18
```

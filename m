From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nice-dcv-client: 2021.2.3797 -> 2024.0.8004
Date: Sun, 28 Dec 2025 21:03:01 +0000
Message-ID: <412817.c3695046743@nixpkgs.nixlore.dev>
In-Reply-To: <412817@nixpkgs.nixlore.dev>
References: <412817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412817#issuecomment-3695046743
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, would you mind updating to `2025.0.8846-1`? Thanks! I also had to add these libraries
```nix
        ffmpeg_7.lib # instead of ffmpeg.lib
        nspr
        nss
        at-spi2-atk
        libxcomposite
        libgbm
```

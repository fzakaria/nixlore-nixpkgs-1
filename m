From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin: 10.9.11 -> 10.10.0
Date: Sun, 03 Nov 2024 13:13:56 +0000
Message-ID: <351966.c2453424016@nixpkgs.nixlore.dev>
In-Reply-To: <351966@nixpkgs.nixlore.dev>
References: <351966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351966#issuecomment-2453424016
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have broken after merge for jellyfin-ffmpeg. Fails building on hydra and locally with incompatible types errors.

Log: https://hydra.nixos.org/build/277152708/nixlog/2

From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: melonDS: fails to resolve audio backends when launched on NixOS due to missing `pipewire-0.3` symbols
Date: Tue, 03 Jun 2025 19:19:22 +0000
Message-ID: <409850.c2936829414@nixpkgs.nixlore.dev>
In-Reply-To: <409850@nixpkgs.nixlore.dev>
References: <409850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409850#issuecomment-2936829414
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yasir-Zafar @yehorb I can't reproduce these issues, the audio in `melonDS` works for me on `nixos-unstable` and `sioyek` launches correctly, could you update nixpkgs and check again? The logs about missing pipewire are still present but they don't seem to cause any issues.

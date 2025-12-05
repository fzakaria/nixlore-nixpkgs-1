From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] asio: 1.24.0 -> 1.36.0
Date: Fri, 05 Dec 2025 09:39:34 +0000
Message-ID: <414478.c3616041214@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478#issuecomment-3616041214
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ioq3-scion
> libpulsar

These two fail on hydra too.

https://hydra.nixos.org/build/314374688
https://hydra.nixos.org/build/314383010



> pc-ble-driver

Yeah, forgot to note, this also fails for me on x86_64-linux even before the change. I just saw related error messages after update, so I fixed my part but it still doesn't build.

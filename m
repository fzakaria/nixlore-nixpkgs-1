From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is linting a build error in writers.writePython3?
Date: Sat, 25 Nov 2023 09:48:15 +0000
Message-ID: <269811.c1826267341@nixpkgs.nixlore.dev>
In-Reply-To: <269811@nixpkgs.nixlore.dev>
References: <269811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269811#issuecomment-1826267341
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know where the documentation is, ([perhaps not yet added](https://github.com/NixOS/nixpkgs/issues/89759)), but you can add the error codes you want to ignore to `flakeIgnore`.
https://nixos.wiki/wiki/Nix-writers

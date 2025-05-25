From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/readeck: improve systemd start target
Date: Sun, 25 May 2025 18:03:33 +0000
Message-ID: <410871.c2907979855@nixpkgs.nixlore.dev>
In-Reply-To: <410871@nixpkgs.nixlore.dev>
References: <410871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410871#issuecomment-2907979855
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't seem to be the only one that got into the footgun of the secret key generation problem. I don't think your example is great though as the secret key ends up in clean in the nix store.

The correct way to do is to use `environmentFile` for setting the secret key. The explanation that it should be used to set the secret key is in the option description, but maybe we should explain it more clearly?

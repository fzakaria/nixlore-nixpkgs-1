From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .
Date: Wed, 21 Aug 2024 12:24:18 +0000
Message-ID: <336186.c2301924888@nixpkgs.nixlore.dev>
In-Reply-To: <336186@nixpkgs.nixlore.dev>
References: <336186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336186#issuecomment-2301924888
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is discussed in detail after [this comment](https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1238414517).
The link is for flatpak, but the problem of not being able to open the default browser seems to occur occasionally, not only with flatpak, and I was able to solve the problem with non-flatpak apps in the same way.

Anyway, add `systemd.user.extraConfig = ...` to your configuration.nix and check it fixes or not.

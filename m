From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: syncthing
Date: Mon, 23 Jun 2025 17:39:53 +0000
Message-ID: <419294.c2997328527@nixpkgs.nixlore.dev>
In-Reply-To: <419294@nixpkgs.nixlore.dev>
References: <419294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419294#issuecomment-2997328527
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an upstream issue in [golang/go](https://github.com/golang/go/commit/70109eb32625487d9c774d602a4fa2422e218f1b), which has been resolved by bumping go version to 1.24.4 in the [nixpkgs unstable branch](https://github.com/NixOS/nixpkgs/commit/bef47710e4d3b228c2434c3304a78e00320ff2fb).

https://hydra.nixos.org/build/300522852

You can try using Syncthing in [nixos-unstable](https://github.com/NixOS/nixpkgs/tree/nixos-unstable).

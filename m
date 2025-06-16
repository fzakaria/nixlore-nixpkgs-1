From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: run `nix build` commands in temporary directory
Date: Mon, 16 Jun 2025 12:10:17 +0000
Message-ID: <417203.c2976385615@nixpkgs.nixlore.dev>
In-Reply-To: <417203@nixpkgs.nixlore.dev>
References: <417203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417203#issuecomment-2976385615
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this really handle things right if someone runs `nixos-rebuild --flake path:./foo`? Or any other similar construction? That's what I was talking about when I said it was error prone.

Fair, it doesn't. Thanks for giving an example, it is much easier to understand what you mean.

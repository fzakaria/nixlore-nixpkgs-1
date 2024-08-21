From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` does not properly support subattributes
Date: Wed, 21 Aug 2024 12:33:58 +0000
Message-ID: <336082.c2301944481@nixpkgs.nixlore.dev>
In-Reply-To: <336082@nixpkgs.nixlore.dev>
References: <336082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336082#issuecomment-2301944481
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also if you want to have both your ideal attribute structure, and something compatible with `nixos-rebuild`, you can write a function to translate your set to `nixosConfigurations`. You may take some inspiration from the famous [flattenTree](https://github.com/divnix/digga/blob/main/src/importers.nix#L2-L59) function.

From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wger
Date: Sat, 30 Nov 2024 21:59:14 +0000
Message-ID: <357565.c2509397516@nixpkgs.nixlore.dev>
In-Reply-To: <357565@nixpkgs.nixlore.dev>
References: <357565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357565#issuecomment-2509397516
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a stab at it, and I got "somewhere". However, the weird way that they abuse invoke seems to wreck havoc on how nix sets up the PYTHON PATHS. Surely there is a easy work around for this.

https://gist.github.com/eyJhb/7babe26bfd08b5de396109e151767441

From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.triton: 3.1.0 -> 3.3.1
Date: Mon, 30 Jun 2025 01:41:27 +0000
Message-ID: <419179.c3017473007@nixpkgs.nixlore.dev>
In-Reply-To: <419179@nixpkgs.nixlore.dev>
References: <419179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419179#issuecomment-3017473007
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Sorry about that, just removing the offending patch gets it to build. I forgot [overwriting](https://github.com/stephen-huan/maipkgs/blob/c14e9aa749b8cd0819fa87c74533f0c389042150/pkgs/default.nix#L78-L85) `patches` _removes_ the previously defined patches...

 I can confirm `nix build .#python3Packages.triton` builds successfully, `nixpkgs-review` is a bit expensive for me.

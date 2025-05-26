From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename `specialArgs`
Date: Mon, 26 May 2025 14:03:18 +0000
Message-ID: <410812.c2909864730@nixpkgs.nixlore.dev>
In-Reply-To: <410812@nixpkgs.nixlore.dev>
References: <410812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410812#issuecomment-2909864730
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moduleInputs perhaps? At least for Flake users it would hint at its immutable and omnipresent nature IMO. `lib.nixosSystem { moduleInputs = { inherit inputs; }; }` also looks pretty neat to me personally

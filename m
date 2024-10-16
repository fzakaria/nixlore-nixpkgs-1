From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: Downgrade Go to 1.22 until upstream supports 1.23
Date: Wed, 16 Oct 2024 02:34:30 +0000
Message-ID: <348925.c2415602286@nixpkgs.nixlore.dev>
In-Reply-To: <348925@nixpkgs.nixlore.dev>
References: <348925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348925#issuecomment-2415602286
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I also prefer it to be in the package itself, as with pkgs/by-name, it will likely be in the package.nix more often than all-packages.nix. However, this doesn't apply to this specific package, as I'm not sure pkgs/by-name has a pattern for a package with multiple diff versions yet.~~

~~That said, I'm not especially attached to that and am happy with whatever the consensus is.~~
Edit: Please see below comments.

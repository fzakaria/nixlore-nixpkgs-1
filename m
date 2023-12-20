From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-direnv: respect configured nix package
Date: Wed, 20 Dec 2023 08:56:32 +0000
Message-ID: <275591.c1864092785@nixpkgs.nixlore.dev>
In-Reply-To: <275591@nixpkgs.nixlore.dev>
References: <275591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275591#issuecomment-1864092785
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we not instead make this the default of the `nix-direnv.package` option, so that it can still be overridden if needed?

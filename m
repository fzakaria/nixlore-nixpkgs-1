From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd service starts every rebuild
Date: Sun, 01 Sep 2024 12:37:14 +0000
Message-ID: <338314.c2323322350@nixpkgs.nixlore.dev>
In-Reply-To: <338314@nixpkgs.nixlore.dev>
References: <338314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338314#issuecomment-2323322350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be because of the socket target here https://github.com/NixOS/nixpkgs/blob/6d53aa808a44c5a522a3b1115d95817b6fcbc840/nixos/modules/virtualisation/libvirtd.nix#L525

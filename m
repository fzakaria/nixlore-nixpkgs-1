From: "fisuri" <fisuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpi-imager: module "adwaita-dark" is not installed
Date: Thu, 19 Jun 2025 12:28:10 +0000
Message-ID: <416914.c2987925328@nixpkgs.nixlore.dev>
In-Reply-To: <416914@nixpkgs.nixlore.dev>
References: <416914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416914#issuecomment-2987925328
X-GitHub-Login: fisuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problem. All due to the fact that the stylix exposes the [qt theme in the system configuration](https://github.com/nix-community/stylix/blob/master/modules/qt/nixos.nix#L6, ), I turned it off and it works.

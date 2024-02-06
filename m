From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Tue, 06 Feb 2024 20:58:54 +0000
Message-ID: <278526.rc1480533354@nixpkgs.nixlore.dev>
In-Reply-To: <278526.patch.c3c87b0068f6@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev> <278526.patch.c3c87b0068f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#discussion_r1480533354
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overseerr/package.nix b/pkgs/by-name/ov/overseerr/package.nix

The _module_ was meant to stay in the original spot `nixos/modules/services/misc/overseerr.nix`.

What was supposed to be moved was the _package_ (i.e. the other file.)

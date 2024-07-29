From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 29 Jul 2024 11:50:44 +0000
Message-ID: <313497.rc1695078248@nixpkgs.nixlore.dev>
In-Reply-To: <313497.rc1643321975@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.rc1643321975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1695078248
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/nixos-option.nix b/pkgs/tools/nix/nixos-option/nixos-option.nix

per the current CI checks, this should be formatted with that formatter now; please rebase on master, `nix-shell`, then `nixfmt <file>`

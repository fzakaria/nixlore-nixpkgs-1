From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Mon, 03 Jun 2024 19:16:53 +0000
Message-ID: <269042.rc1624932357@nixpkgs.nixlore.dev>
In-Reply-To: <269042.patch.f6bed958b88b@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev> <269042.patch.f6bed958b88b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#discussion_r1624932357
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesonlsp/package.nix b/pkgs/by-name/me/mesonlsp/package.nix
> @@ -0,0 +1,155 @@
> +{ lib

Can you please pass this new file through `nixfmt-rfc-style` ?

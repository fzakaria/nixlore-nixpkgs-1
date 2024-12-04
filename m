From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metal-stack-metalctl: init at 0.16.2
Date: Wed, 04 Dec 2024 08:49:51 +0000
Message-ID: <316080.rc1868986034@nixpkgs.nixlore.dev>
In-Reply-To: <316080.patch.daf5cd3e99e3@nixpkgs.nixlore.dev>
References: <316080@nixpkgs.nixlore.dev> <316080.patch.daf5cd3e99e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316080#discussion_r1868986034
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metal-stack-metalctl/package.nix b/pkgs/by-name/me/metal-stack-metalctl/package.nix
> @@ -0,0 +1,48 @@
> +{ lib
> +, buildGoModule

Please format with nixfmt-rfc-style. LGTM otherwise

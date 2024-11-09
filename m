From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runpodctl: init at 1.14.4
Date: Sat, 09 Nov 2024 11:25:30 +0000
Message-ID: <300790.rc1835343314@nixpkgs.nixlore.dev>
In-Reply-To: <300790.patch.daa4e17814bb@nixpkgs.nixlore.dev>
References: <300790@nixpkgs.nixlore.dev> <300790.patch.daa4e17814bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300790#discussion_r1835343314
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/runpodctl/package.nix b/pkgs/by-name/ru/runpodctl/package.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, buildGoModule

Please format with the new formatter

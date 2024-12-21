From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlm: init at unstable
Date: Sat, 21 Dec 2024 20:25:00 +0000
Message-ID: <366952.rc1894683101@nixpkgs.nixlore.dev>
In-Reply-To: <366952.patch.67146764bb1d@nixpkgs.nixlore.dev>
References: <366952@nixpkgs.nixlore.dev> <366952.patch.67146764bb1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366952#discussion_r1894683101
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlm/package.nix b/pkgs/by-name/tl/tlm/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  pkgs,
> +  lib,
> +  fetchFromGitHub,
> +  buildGoModule,
> +  ollamaVariant ? pkgs.ollama,

just let it receive ollama using the ollama parameter, that way you can omit pkgs parameter

to change that you can always use a override later

it's basically dependency injection!

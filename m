From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fishPlugins: init multiple fish shell plugins
Date: Mon, 02 Dec 2024 19:43:19 +0000
Message-ID: <361183.rc1866512329@nixpkgs.nixlore.dev>
In-Reply-To: <361183.patch.3829fa99cc6e@nixpkgs.nixlore.dev>
References: <361183@nixpkgs.nixlore.dev> <361183.patch.3829fa99cc6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361183#discussion_r1866512329
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/node-binpath.nix b/pkgs/shells/fish/plugins/node-binpath.nix
> @@ -0,0 +1,20 @@
> +{ lib, buildFishPlugin, fetchFromGitHub }:
> +
> +buildFishPlugin rec {
> +  pname = "node-binpath";
> +  version = "unversioned";

"Unversioned" packages in Nixpkgs follow the format `0-unstable-YYYY-MM-DD`, where `YYYY-MM-DD` is the date of the most recent revision. Note that the initial `0` is required for comparing versions.

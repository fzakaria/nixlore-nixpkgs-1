From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow-launcher: init at 9.9.10132
Date: Thu, 13 Mar 2025 10:05:53 +0000
Message-ID: <365034.rc1993178994@nixpkgs.nixlore.dev>
In-Reply-To: <365034.patch.a195de7f3bc6@nixpkgs.nixlore.dev>
References: <365034@nixpkgs.nixlore.dev> <365034.patch.a195de7f3bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365034#discussion_r1993178994
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow-launcher/package.nix b/pkgs/by-name/sh/shadow-launcher/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  lib,
> +  fetchurl,
> +  appimageTools,
> +}:
> +
> +let
> +  pname = "shadow-launcher";
> +  version = "9.9.10132";

How did you figure out the right version code?

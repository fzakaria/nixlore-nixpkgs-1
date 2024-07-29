From: "lriesebos" <lriesebos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfortivpn-webview: init at 1.2.0
Date: Mon, 29 Jul 2024 02:45:47 +0000
Message-ID: <302409.rc1694441874@nixpkgs.nixlore.dev>
In-Reply-To: <302409.rc1694359018@nixpkgs.nixlore.dev>
References: <302409@nixpkgs.nixlore.dev> <302409.rc1694359018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302409#discussion_r1694441874
X-GitHub-Login: lriesebos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfortivpn-webview/package.nix b/pkgs/by-name/op/openfortivpn-webview/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +let
> +  version = "1.2.0";
> +in
> +
> +buildNpmPackage {
> +  inherit version;
> +
> +  pname = "openfortivpn-webview";

thanks for the suggestion, updated that accordingly! also noticed that RFC-166 formatting came through in the meanwhile, so got that reformatted too (after two retries).

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metacubexd: init at 1.140.0
Date: Sun, 02 Jun 2024 22:05:11 +0000
Message-ID: <297721.rc1623660197@nixpkgs.nixlore.dev>
In-Reply-To: <297721@nixpkgs.nixlore.dev>
References: <297721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297721#discussion_r1623660197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yacd/package.nix b/pkgs/by-name/ya/yacd/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +, stdenvNoCC
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "yacd";
> +  version = "0.3.8";
> +
> +  src = fetchurl {
> +    url = "https://github.com/haishanh/yacd/releases/download/v${finalAttrs.version}/yacd.tar.xz";

same here

From: "kenshineto" <kenshineto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Fri, 02 May 2025 15:03:57 +0000
Message-ID: <395534.rc2071748488@nixpkgs.nixlore.dev>
In-Reply-To: <395534.rc2071724945@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev> <395534.rc2071724945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#discussion_r2071748488
X-GitHub-Login: kenshineto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "2.5.7";
> +  src = fetchurl {
> +    url = "https://github.com/homestuck/unofficial-homestuck-collection/releases/download/${version}/The-Unofficial-Homestuck-Collection-${version}.AppImage";
> +    hash = "sha256-Nd+Uf3HY8MNx/8IZW5lLqsead6LMptjyVT1tTfl8K1A=";
> +  };
> +  contents = appimageTools.extract { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {

The rewrite was announced. There is no information if it was even started, or how long it's along. This package is already in active use by the entire homestuck community, as its the only way to truly be part of it. The official website has been broken for years, so without this program users cannot read the web comic.

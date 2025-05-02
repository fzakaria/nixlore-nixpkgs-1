From: "kenshineto" <kenshineto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Fri, 02 May 2025 15:12:13 +0000
Message-ID: <395534.rc2071759243@nixpkgs.nixlore.dev>
In-Reply-To: <395534.rc2071724945@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev> <395534.rc2071724945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#discussion_r2071759243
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

The official website https://homestuck.com recently has been fallen offline. Even before that, most of the animations, and entire interative video games were all either reduced to 360p terrible youtube videos, or completely broken.

I also want to note that even though this project it called "unofficial-homestuck-collection", it is approved as the currently official way to read the web comic by the IP owners (until they can rewrite the collection).

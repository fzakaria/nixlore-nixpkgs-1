From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ios: 1.0.121 -> 1.0.143
Date: Fri, 13 Sep 2024 17:37:16 +0000
Message-ID: <341383.rc1759245046@nixpkgs.nixlore.dev>
In-Reply-To: <341383.rc1759063202@nixpkgs.nixlore.dev>
References: <341383@nixpkgs.nixlore.dev> <341383.rc1759063202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341383#discussion_r1759245046
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/go-ios/default.nix b/pkgs/tools/misc/go-ios/default.nix
> @@ -2,34 +2,51 @@
> [...]
> -  checkFlags = [
> -    "-tags=fast"
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    libusb1.dev

Fixed in latest push, thanks! :) Appreciate you pointing out where also, didn't expect that.

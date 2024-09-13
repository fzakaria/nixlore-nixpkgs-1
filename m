From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Fri, 13 Sep 2024 00:24:43 +0000
Message-ID: <336801.rc1757747728@nixpkgs.nixlore.dev>
In-Reply-To: <336801.patch.2ddb668beb79@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev> <336801.patch.2ddb668beb79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#discussion_r1757747728
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  '';
> +  passthru = {
> +    inherit apple_libffi;
> +  };
> +  meta = {
> +    description = "The Python <-> Objective-C Bridge with bindings for macOS frameworks";
> +    homepage = "https://pypi.org/project/pyobjc-core/";
> +    platforms = lib.platforms.darwin;

Please add yourself to `meta.maintainers`.

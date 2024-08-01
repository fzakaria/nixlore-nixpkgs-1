From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinytag: init at 1.10.1
Date: Thu, 01 Aug 2024 02:19:17 +0000
Message-ID: <331372.rc1699304734@nixpkgs.nixlore.dev>
In-Reply-To: <331372.patch.54d0da017b1d@nixpkgs.nixlore.dev>
References: <331372@nixpkgs.nixlore.dev> <331372.patch.54d0da017b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331372#discussion_r1699304734
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinytag/default.nix b/pkgs/development/python-modules/tinytag/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    touch .github/{README.md,LICENSE}
> +  '';
> +
> +  pythonImportsCheck = [ "tinytag" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {

Please add `meta.homepage`.

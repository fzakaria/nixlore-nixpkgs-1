From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kittycad-kcl-lsp: init at 0.1.61
Date: Wed, 13 Nov 2024 13:54:03 +0000
Message-ID: <355668.rc1840322758@nixpkgs.nixlore.dev>
In-Reply-To: <355668.rc1840320810@nixpkgs.nixlore.dev>
References: <355668@nixpkgs.nixlore.dev> <355668.rc1840320810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355668#discussion_r1840322758
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl-language-server/package.nix b/pkgs/by-name/kc/kcl-language-server/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-VtrR4v0BJWYdoYFDJpWnmVqDhZMlPGm+g9yjxYfcFxQ=";
> +  };
> +
> +  cargoHash = "sha256-87S+8uyACWx6URGJGcFdfPbH6UJnR+7685zFSof27Do=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = with lib; {

meta.changelog is missing

> meta.changelog = "https://github.com/KittyCAD/kcl-lsp/releases/tag/v${version}";

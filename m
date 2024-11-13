From: "jljox" <jljox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kittycad-kcl-lsp: init at 0.1.61
Date: Wed, 13 Nov 2024 23:42:10 +0000
Message-ID: <355668.rc1841327495@nixpkgs.nixlore.dev>
In-Reply-To: <355668.rc1840356028@nixpkgs.nixlore.dev>
References: <355668@nixpkgs.nixlore.dev> <355668.rc1840356028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355668#discussion_r1841327495
X-GitHub-Login: jljox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl-language-server/package.nix b/pkgs/by-name/kc/kcl-language-server/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = with lib; {
> +    description = "The kcl language server";
> +    homepage = "https://github.com/KittyCAD/kcl-lsp";
> +    license = licenses.mit;
> +    maintainers = [ ];

Thanks @Aleksanaa for the feedback. I'm new to contributing and I'd like some advice on finding a maintainer for this. 
Could you point me to some documentations for this please?

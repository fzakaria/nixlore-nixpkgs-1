From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kittycad-kcl-lsp: init at 0.1.61
Date: Wed, 13 Nov 2024 14:08:53 +0000
Message-ID: <355668.rc1840355469@nixpkgs.nixlore.dev>
In-Reply-To: <355668.rc1840333090@nixpkgs.nixlore.dev>
References: <355668@nixpkgs.nixlore.dev> <355668.rc1840333090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355668#discussion_r1840355469
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl-language-server/package.nix b/pkgs/by-name/kc/kcl-language-server/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-87S+8uyACWx6URGJGcFdfPbH6UJnR+7685zFSof27Do=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = with lib; {
> +    description = "The kcl language server";

And not starting with `A`, `An`, `The`. See https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

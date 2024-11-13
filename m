From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kittycad-kcl-lsp: init at 0.1.61
Date: Wed, 13 Nov 2024 13:59:08 +0000
Message-ID: <355668.rc1840333090@nixpkgs.nixlore.dev>
In-Reply-To: <355668@nixpkgs.nixlore.dev>
References: <355668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355668#discussion_r1840333090
X-GitHub-Login: superherointj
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

```suggestion
    description = "The kcl language server";
```
This description needs to be improved to make clear which KCL LSP is this. Mention of KittyCAD is important to show it is unrelated to [Kubernetes KCL](https://www.kcl-lang.io/).

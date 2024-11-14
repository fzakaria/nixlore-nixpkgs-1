From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kittycad-kcl-lsp: init at 0.1.61
Date: Thu, 14 Nov 2024 02:29:36 +0000
Message-ID: <355668.rc1841477518@nixpkgs.nixlore.dev>
In-Reply-To: <355668.patch.892b1f3a1c74@nixpkgs.nixlore.dev>
References: <355668@nixpkgs.nixlore.dev> <355668.patch.892b1f3a1c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355668#discussion_r1841477518
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kittycad-kcl-lsp/package.nix b/pkgs/by-name/ki/kittycad-kcl-lsp/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  cargoHash = "sha256-51eFOJnc/GqgXtfVx/omR+KuC7x/oKGGR+s0z6nKXBg=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = with lib; {
> +    description = "KittyCAD Language Server. This is unrelated to https://www.kcl-lang.io/";
> +    homepage = "https://github.com/KittyCAD/kcl-lsp";
> +    license = licenses.mit;

```suggestion
    license = lib.licenses.mit;
```

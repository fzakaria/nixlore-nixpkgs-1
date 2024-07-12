From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-preview: explicitly add name in deprecation message
Date: Fri, 12 Jul 2024 08:03:23 +0000
Message-ID: <326482.rc1675475476@nixpkgs.nixlore.dev>
In-Reply-To: <326482.patch.851ed73568ca@nixpkgs.nixlore.dev>
References: <326482@nixpkgs.nixlore.dev> <326482.patch.851ed73568ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326482#discussion_r1675475476
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1373,7 +1373,7 @@ mapAliases ({
>    trustedGrub-for-HP = throw "trustedGrub-for-HP has been removed, because it is not maintained upstream anymore"; # Added 2023-05-10
>    tvbrowser-bin = tvbrowser; # Added 2023-03-02
>    typst-fmt = typstfmt; # Added 2023-07-15
> -  typst-preview = throw "The features of this program have been consolidated to 'tinymist', an all-in-one language server for typst"; # Added 2024-07-07
> +  typst-preview = throw "The features of typst-preview have been consolidated to 'tinymist', an all-in-one language server for typst"; # Added 2024-07-07

```suggestion
  typst-preview = throw "The features of 'typst-preview' have been consolidated to 'tinymist', an all-in-one language server for typst"; # Added 2024-07-07
```

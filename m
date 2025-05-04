From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meowpdf: init at 1.0.0
Date: Sun, 04 May 2025 13:16:02 +0000
Message-ID: <404117.rc2072615894@nixpkgs.nixlore.dev>
In-Reply-To: <404117.patch.4c3ce3fc9e8c@nixpkgs.nixlore.dev>
References: <404117@nixpkgs.nixlore.dev> <404117.patch.4c3ce3fc9e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404117#discussion_r2072615894
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meowpdf/package.nix b/pkgs/by-name/me/meowpdf/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    rustPlatform.bindgenHook
> +  ];
> +
> +  meta = {
> +    description = "A PDF viewer for the Kitty terminal with GUI-like usage and Vim-like keybindings written in Rust";

```suggestion
    description = "PDF viewer for the Kitty terminal with GUI-like usage and Vim-like keybindings written in Rust";
```

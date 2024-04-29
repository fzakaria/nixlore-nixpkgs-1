From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.42crunch.vscode-openapi: 4.25.1 -> 4.25.3
Date: Mon, 29 Apr 2024 20:51:49 +0000
Message-ID: <307296.rc1583746839@nixpkgs.nixlore.dev>
In-Reply-To: <307296.patch.494e5dc391d2@nixpkgs.nixlore.dev>
References: <307296@nixpkgs.nixlore.dev> <307296.patch.494e5dc391d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307296#discussion_r1583746839
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -90,8 +90,8 @@ let
>          mktplcRef = {
>            publisher = "42Crunch";
>            name = "vscode-openapi";
> -          version = "4.25.1";
> -          sha256 = "+hKQUJp9c0oyhePFmQEXAqtqKL3fkQ1nhopUPnhRZc4=";
> +          version = "4.25.3";
> +          sha256 = "1kz/M2od2gLSFgqW6LsPHgtm+BwXA+0+7z3HyqNmsOg=";

```suggestion
          hash = "sha256-1kz/M2od2gLSFgqW6LsPHgtm+BwXA+0+7z3HyqNmsOg=";
```
Please convert to hash / SRI.

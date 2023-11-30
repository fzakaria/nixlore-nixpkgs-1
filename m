From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: 0.3.1 -> 0.4.1
Date: Thu, 30 Nov 2023 20:58:58 +0000
Message-ID: <271261.rc1411255192@nixpkgs.nixlore.dev>
In-Reply-To: <271261.patch.2adf7b9c77ae@nixpkgs.nixlore.dev>
References: <271261@nixpkgs.nixlore.dev> <271261.patch.2adf7b9c77ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271261#discussion_r1411255192
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3555,8 +3555,8 @@ let
>          mktplcRef = {
>            name = "uiua-vscode";
>            publisher = "uiua-lang";
> -          version = "0.0.24";
> -          sha256 = "sha256-/MLeBsnUdzcDB4nUrugEF05HKqC30G9muYKvmlnLM7U=";
> +          version = "0.0.25";
> +          sha256 = "sha256-qM+CLV8jWYkJWXZyELnR1H9pSWFifAOGqH+LgHr7nNA=";

```suggestion
          hash = "sha256-qM+CLV8jWYkJWXZyELnR1H9pSWFifAOGqH+LgHr7nNA=";
```

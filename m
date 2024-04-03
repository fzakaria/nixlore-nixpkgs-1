From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.ms-vscode.test-adapter-converter: init at 0.1.9
Date: Wed, 03 Apr 2024 20:04:19 +0000
Message-ID: <300670.rc1550385631@nixpkgs.nixlore.dev>
In-Reply-To: <300670.patch.8f54b0d199f0@nixpkgs.nixlore.dev>
References: <300670@nixpkgs.nixlore.dev> <300670.patch.8f54b0d199f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300670#discussion_r1550385631
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3113,6 +3113,21 @@ let
> [...]
> +        mktplcRef = {
> +          name = "test-adapter-converter";
> +          publisher = "ms-vscode";
> +          version = "0.1.9";
> +          sha256 = "sha256-M53jhAVawk2yCeSrLkWrUit3xbDc0zgCK2snbK+BaSs=";
> +        };
> +        meta = {
> +          description = "A Visual Studio Code extension that converts from the Test Explorer UI API into native VS Code testing. ";

```suggestion
          description = "A Visual Studio Code extension that converts from the Test Explorer UI API into native VS Code testing";
```
It should end without `.`. Also no spaces.

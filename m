From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.griimick.vhs: init at 0.0.4
Date: Sun, 05 Nov 2023 12:57:50 +0000
Message-ID: <265634.rc1382571103@nixpkgs.nixlore.dev>
In-Reply-To: <265634.patch.1c0608175ffc@nixpkgs.nixlore.dev>
References: <265634@nixpkgs.nixlore.dev> <265634.patch.1c0608175ffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265634#discussion_r1382571103
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1744,6 +1744,22 @@ let
> [...]
> +        mktplcRef = {
> +          name = "vhs";
> +          publisher = "griimick";
> +          version = "0.0.4";
> +          sha256 = "sha256-zAy8o5d2pK5ra/dbwoLgPAQAYfRQtUYQjisWYgIhsXA=";
> +        };
> +        meta = {
> +          description = "Visual Studio Code extension providing syntax support for VHS .tape files.";

```suggestion
          description = "Visual Studio Code extension providing syntax support for VHS .tape files";
```

From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vue.volar: init 2.0.16
Date: Wed, 01 May 2024 20:03:20 +0000
Message-ID: <308312.rc1586765900@nixpkgs.nixlore.dev>
In-Reply-To: <308312.patch.b0b6fb6b7aeb@nixpkgs.nixlore.dev>
References: <308312@nixpkgs.nixlore.dev> <308312.patch.b0b6fb6b7aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308312#discussion_r1586765900
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4571,6 +4571,22 @@ let
> [...]
> +        mktplcRef = {
> +          name = "volar";
> +          publisher = "Vue";
> +          version = "2.0.16";
> +          hash = "sha256-RTBbF7qahYP4L7SZ/5aCM/e5crZAyyPRcgL48FVL1jk=";
> +        };
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items/Vue.volar/changelog";

```suggestion
          changelog = "https://github.com/vuejs/language-tools/blob/master/CHANGELOG.md";
```
The other changelog is just a link to this address.

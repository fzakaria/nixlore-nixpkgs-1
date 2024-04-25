From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.discloud.discloud: init 2.21.2
Date: Thu, 25 Apr 2024 11:46:49 +0000
Message-ID: <306549.rc1579333470@nixpkgs.nixlore.dev>
In-Reply-To: <306549.patch.0fc77d811dc3@nixpkgs.nixlore.dev>
References: <306549@nixpkgs.nixlore.dev> <306549.patch.0fc77d811dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306549#discussion_r1579333470
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1268,6 +1268,23 @@ let
> [...]
> +          publisher = "discloud";
> +          name = "discloud";
> +          version = "2.21.2";
> +          hash = "sha256-es1WjKchxC2hIWOkIRuf5MqMjTYu6qcBgo8abCqTjFc=";
> +        };
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items/discloud.discloud/changelog";
> +          description = "This extension makes it easy to host and manage applications on Discloud through Visual Studio Code.";

```suggestion
          description = "A Visual Studio Code extension for hosting and managing applications on Discloud";
```

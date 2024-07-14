From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] azure-cli: remove unnecessary pins
Date: Sun, 14 Jul 2024 15:53:24 +0000
Message-ID: <326840.rc1677160438@nixpkgs.nixlore.dev>
In-Reply-To: <326840.patch.c2596337f131@nixpkgs.nixlore.dev>
References: <326840@nixpkgs.nixlore.dev> <326840.patch.c2596337f131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326840#discussion_r1677160438
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
> @@ -86,6 +86,8 @@ let
>            "azure.cli.telemetry"
>            "azure.cli.core"
>          ];
> +
> +        meta.downloadPage = "https://github.com/Azure/azure-cli/tree/dev/src/azure-cli-core/";

```suggestion
        meta.downloadPage = "https://github.com/Azure/azure-cli/tree/azure-cli-${version}/src/azure-cli-core/";
```
Same for the telemetry download page.

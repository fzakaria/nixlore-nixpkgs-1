From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: set pname
Date: Sat, 09 Nov 2024 20:49:19 +0000
Message-ID: <354740.rc1835522149@nixpkgs.nixlore.dev>
In-Reply-To: <354740.patch.7b47ad2dfd84@nixpkgs.nixlore.dev>
References: <354740@nixpkgs.nixlore.dev> <354740.patch.7b47ad2dfd84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354740#discussion_r1835522149
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -88,7 +88,7 @@ let
>          "vsix"
>        ])
>        // {
> -        name = "${mktplcRef.publisher}-${mktplcRef.name}-${mktplcRef.version}";
> +        name = "${mktplcRef.publisher}-${mktplcRef.name}";

```suggestion
        pname = "${mktplcRef.publisher}-${mktplcRef.name}";
```

Shouldn't this be ^^ ?

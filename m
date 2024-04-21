From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.davidanson.vscode-markdownlint: 0.54.0 -> 0.55.0
Date: Sun, 21 Apr 2024 15:55:15 +0000
Message-ID: <305303.rc1573839086@nixpkgs.nixlore.dev>
In-Reply-To: <305303.patch.d78c59c1d8c2@nixpkgs.nixlore.dev>
References: <305303@nixpkgs.nixlore.dev> <305303.patch.d78c59c1d8c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305303#discussion_r1573839086
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -918,8 +918,8 @@ let
>          mktplcRef = {
>            name = "vscode-markdownlint";
>            publisher = "DavidAnson";
> -          version = "0.54.0";
> -          sha256 = "sha256-BrPFFRspJIz1U08hPbLziCmRUeZv2NhRrTCx6qvhOJw=";
> +          version = "0.55.0";
> +          sha256 = "sha256-slfHfRPcuRu+649n6kAr2bv9H6J+DvYVN/ysq1QpPQM=";

```suggestion
          hash = "sha256-slfHfRPcuRu+649n6kAr2bv9H6J+DvYVN/ysq1QpPQM=";
```

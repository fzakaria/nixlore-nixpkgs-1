From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.tekumara.typos-vscode: init at 0.1.18
Date: Sat, 04 May 2024 20:56:29 +0000
Message-ID: <309105.rc1590140200@nixpkgs.nixlore.dev>
In-Reply-To: <309105.patch.e94ecdea5ac7@nixpkgs.nixlore.dev>
References: <309105@nixpkgs.nixlore.dev> <309105.patch.e94ecdea5ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309105#discussion_r1590140200
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/tekumara.typos-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/tekumara.typos-vscode/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +vscode-utils.buildVscodeMarketplaceExtension {
> +  mktplcRef = {
> +    name = "tekumara";
> +    publisher = "typos-vscode";
> +    # Please update the corresponding binary (typos-lsp) when updating
> +    # this extension.
> +    version = "0.1.18";
> +    hash = "";

```suggestion
    hash = "";
```
Hash is empty.

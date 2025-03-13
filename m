From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rescript-language-server: init at 1.62.0
Date: Thu, 13 Mar 2025 07:22:55 +0000
Message-ID: <379703.rc1992925301@nixpkgs.nixlore.dev>
In-Reply-To: <379703.patch.246146fb401a@nixpkgs.nixlore.dev>
References: <379703@nixpkgs.nixlore.dev> <379703.patch.246146fb401a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379703#discussion_r1992925301
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/default.nix
> @@ -23,6 +24,8 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
>      inherit version;
>      hash = "sha256-yUAhysTM9FXo9ZAzrto+tnjnofIUEQAGBg3tjIainrY=";
>    };
> +

```suggestion
  passthru.rescript-editor-analysis = rescript-editor-analysis;
```

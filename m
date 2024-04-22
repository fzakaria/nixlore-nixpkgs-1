From: "Laurent2916" <Laurent2916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.github.copilot-chat: 0.13.2024022301 -> 0.14.2024032901
Date: Mon, 22 Apr 2024 08:19:41 +0000
Message-ID: <305830.rc1574329332@nixpkgs.nixlore.dev>
In-Reply-To: <305830.patch.0eae1a3a3523@nixpkgs.nixlore.dev>
References: <305830@nixpkgs.nixlore.dev> <305830.patch.0eae1a3a3523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305830#discussion_r1574329332
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1773,8 +1773,8 @@ let
>          mktplcRef = {
>            publisher = "github";
>            name = "copilot-chat";
> -          version = "0.13.2024022301"; # compatible with vscode >= 1.87
> -          hash = "sha256-WdojLEdrg6iqTH/cNPEWb6VEfk+gIHh2M5GHrAURjy8=";
> +          version = "0.14.2024032901";  # copatible with vscode 1.88.1

```suggestion
          version = "0.14.2024032901";  # compatible with vscode 1.88.1
```

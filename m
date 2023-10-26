From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: 0.0.22 -> 0.0.23
Date: Thu, 26 Oct 2023 05:00:22 +0000
Message-ID: <263447.rc1372585695@nixpkgs.nixlore.dev>
In-Reply-To: <263447.patch.6c41b2d4f8b6@nixpkgs.nixlore.dev>
References: <263447@nixpkgs.nixlore.dev> <263447.patch.6c41b2d4f8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263447#discussion_r1372585695
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3521,8 +3521,8 @@ let
>          mktplcRef = {
>            name = "uiua-vscode";
>            publisher = "uiua-lang";
> -          version = "0.0.19";
> -          sha256 = "sha256-Tww1urq6CfLma254Sn5lwOYwbvxAeDZuBuFBQlzks1c=";
> +          version = "0.0.21";
> +          sha256 = "sha256-u57U/MmxvionFZp/tLK/KpddaxA/SUffeggKBSzmsXo=";

(non-blocking)
```suggestion
          hash = "sha256-u57U/MmxvionFZp/tLK/KpddaxA/SUffeggKBSzmsXo=";
```

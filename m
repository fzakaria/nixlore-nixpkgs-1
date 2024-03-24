From: "Laurent2916" <Laurent2916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.catppuccin.catppuccin-vsc-icons: 0.12.0 -> 1.10.0
Date: Sun, 24 Mar 2024 15:33:45 +0000
Message-ID: <275798.rc1536843939@nixpkgs.nixlore.dev>
In-Reply-To: <275798.rc1534493621@nixpkgs.nixlore.dev>
References: <275798@nixpkgs.nixlore.dev> <275798.rc1534493621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275798#discussion_r1536843939
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -602,8 +602,8 @@ let
>            mktplcRef = {
>              name = "catppuccin-vsc-icons";
>              publisher = "catppuccin";
> -            version = "0.12.0";
> -            sha256 = "sha256-i47tY6DSVtV8Yf6AgZ6njqfhaUFGEpgbRcBF70l2Xe0=";
> +            version = "0.30.0";

Hi @superherointj, thanks for the review. I update the version and hash, though I left the description as is, to be consistent with `vscode-extensions.catppuccin.catppuccin-vsc` above.

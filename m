From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: Github copilot bumps
Date: Sun, 17 Mar 2024 21:54:37 +0000
Message-ID: <294690.rc1527622652@nixpkgs.nixlore.dev>
In-Reply-To: <294690.rc1524713583@nixpkgs.nixlore.dev>
References: <294690@nixpkgs.nixlore.dev> <294690.rc1524713583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294690#discussion_r1527622652
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1802,7 +1802,7 @@ let
>          mktplcRef = {
>            publisher = "github";
>            name = "copilot-chat";
> -          version = "0.12.2024013003"; # latest version compatible with vscode 1.86
> +          version = "0.14.2024030801"; # compatible with vscode >= 1.87

Fixed in https://github.com/NixOS/nixpkgs/pull/296765

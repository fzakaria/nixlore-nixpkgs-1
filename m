From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Sat, 15 Mar 2025 11:04:47 +0000
Message-ID: <389585.rc1996771087@nixpkgs.nixlore.dev>
In-Reply-To: <389585.rc1996723245@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.rc1996723245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1996771087
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update-script/package.nix b/pkgs/by-name/vs/vscode-extensions-update-script/package.nix
> @@ -0,0 +1,13 @@
> +{
> +  lib,
> +  vscode-extensions-update,
> +}:
> +
> +{

Perhaps follow https://github.com/NixOS/nixpkgs/blob/fb9687150778598f69c31f36e01a6172592418ab/pkgs/by-name/ni/nix-update/nix-update-script.nix?

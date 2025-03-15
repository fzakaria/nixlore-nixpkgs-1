From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Sat, 15 Mar 2025 10:11:30 +0000
Message-ID: <389585.rc1996723245@nixpkgs.nixlore.dev>
In-Reply-To: <389585.r2687588830@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.r2687588830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1996723245
X-GitHub-Login: drupol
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

This is not a derivation and it won't work. I suggest checking out similar packages in pkgs/by-name to find some inspiration and do the same in here (I don't have access to the repository at the moment, but I'll edit this message later to add some examples).

Also, what's the reason to create 2 packages? :
- vscode-extensions-update-script
- vscode-extensions-update

Thank you!

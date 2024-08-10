From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: improve desktop file handling
Date: Sat, 10 Aug 2024 18:53:31 +0000
Message-ID: <333735.rc1712688975@nixpkgs.nixlore.dev>
In-Reply-To: <333735.rc1712688880@nixpkgs.nixlore.dev>
References: <333735@nixpkgs.nixlore.dev> <333735.rc1712688880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333735#discussion_r1712688975
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -134,7 +134,7 @@ in
>        startupNotify = true;
>        startupWMClass = shortName;
>        categories = [ "Utility" "TextEditor" "Development" "IDE" ];
> -      mimeTypes = [ "text/plain" "inode/directory" ];
> +      mimeTypes = [ "text/plain" ];

oh, I guess they removed that upstream too.

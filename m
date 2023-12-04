From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] devcontainers-cli: init at 0.54.1
Date: Mon, 04 Dec 2023 22:47:28 +0000
Message-ID: <271392.rc1414597335@nixpkgs.nixlore.dev>
In-Reply-To: <271392.patch.b411525bacd7@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev> <271392.patch.b411525bacd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392#discussion_r1414597335
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1766,6 +1766,8 @@ with pkgs;
>  
>    davinci-resolve-studio = callPackage ../applications/video/davinci-resolve { studioVariant = true; };
>  
> +  devcontainers-cli = callPackage ../development/tools/devcontainers-cli { };

I see there's already a merge conflict due to this file. It's not a blocker, but maybe it would be better to put it in `pkgs/by-name`?
